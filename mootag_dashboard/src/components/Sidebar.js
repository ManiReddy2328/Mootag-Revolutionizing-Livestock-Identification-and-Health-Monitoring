import React, { useState, useEffect } from 'react';
import { supabase } from '../lib/supabase';
import './Sidebar.css';

const Sidebar = ({ onTableSelect }) => {
  const [tables, setTables] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    fetchTableNames();
  }, []);

  const fetchTableNames = async () => {
    try {
      setLoading(true);
      setError(null);
      
      // Try RPC function first
      const { data: rpcData, error: rpcError } = await supabase.rpc('get_all_tables');
      
      if (rpcError) {
        console.warn('RPC function failed, trying alternative approach:', rpcError);
        
        // Fallback: Use information_schema query
        const { data: schemaData, error: schemaError } = await supabase
          .from('information_schema.tables')
          .select('table_name')
          .eq('table_schema', 'public')
          .eq('table_type', 'BASE TABLE')
          .like('table_name', 'cow_%')
          .order('table_name');
        
        if (schemaError) {
          throw schemaError;
        }
        
        console.log('Raw data from schema query:', schemaData);
        
        // Convert to the expected format
        const formattedTables = (schemaData || []).map((table, index) => ({
          table_name: table.table_name,
          id: index
        }));
        
        console.log('Formatted tables:', formattedTables);
        setTables(formattedTables);
      } else {
        console.log('Raw data from RPC:', rpcData);
        
        // Handle different possible data structures from RPC
        let tableNames = [];
        if (Array.isArray(rpcData)) {
          if (rpcData.length > 0 && typeof rpcData[0] === 'string') {
            // Array of strings
            tableNames = rpcData;
          } else if (rpcData.length > 0 && rpcData[0].table_name) {
            // Array of objects with table_name property
            tableNames = rpcData.map(item => item.table_name);
          }
        }
        
        // Convert to the expected format with table_name property
        const formattedTables = tableNames.map((tableName, index) => ({
          table_name: tableName,
          id: index // Add unique ID for React key
        }));
        
        console.log('Formatted tables:', formattedTables);
        setTables(formattedTables);
      }
      
    } catch (err) {
      console.error('Error fetching table names:', err);
      setError('Failed to connect to database. Please check your Supabase configuration.');
    } finally {
      setLoading(false);
    }
  };

  const formatTableName = (tableName) => {
    if (!tableName) return { cowId: '', name: '' };
    
    // Handle both old format (table.table_name) and new format (tableName)
    const name = typeof tableName === 'string' ? tableName : tableName.table_name;
    
    // Extract cow ID and name from table name
    const parts = name.split('_');
    if (parts.length >= 3) {
      const cowId = `${parts[0].toUpperCase()}_${parts[1]}`;
      const cowName = parts[2].charAt(0).toUpperCase() + parts[2].slice(1);
      return { cowId, name: cowName };
    }
    return { cowId: name, name: name };
  };

  return (
    <div className="sidebar">
      <div className="sidebar-header">
        <h3>Cow Tables</h3>
      </div>
      <div className="sidebar-content">
        {loading && (
          <div className="loading-state">Loading tables...</div>
        )}
        {error && (
          <div className="error-state">{error}</div>
        )}
        {!loading && !error && tables.length === 0 && (
          <div className="no-tables-state">No tables found</div>
        )}
        {!loading && !error && tables.length > 0 && (
          <div className="tables-list">
            {tables.map((table, index) => {
              const { cowId, name } = formatTableName(table.table_name);
              return (
                <div 
                  key={table.id || table.table_name || index} 
                  className="table-card"
                  onClick={() => onTableSelect(table.table_name)}
                >
                  <div className="table-card-header">
                    <span className="cow-name">{name}</span>
                    <span className="cow-id">{cowId}</span>
                  </div>
                  <div className="table-card-body">
                    <span className="table-name">{table.table_name}</span>
                  </div>
                </div>
              );
            })}
          </div>
        )}
      </div>
    </div>
  );
};

export default Sidebar;
