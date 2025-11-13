import React, { useState, useEffect } from 'react';
import { supabase } from '../lib/supabase';
import DataVisualization from './DataVisualization';
import './TableData.css';

const TableData = ({ tableName, onClose }) => {
  const [data, setData] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [showRemarkModal, setShowRemarkModal] = useState(false);
  const [remarkData, setRemarkData] = useState([]);

  useEffect(() => {
    const fetchTableData = async () => {
      try {
        setLoading(true);
        setError(null);
        
        const { data: tableData, error } = await supabase
          .from(tableName)
          .select('*')
          .order('last_update', { ascending: false })
          .limit(50);
        
        if (error) {
          throw error;
        }
        
        setData(tableData || []);
        
        // Check for remark data
        const remarks = (tableData || []).filter(record => record.remark && record.remark.trim() !== '');
        setRemarkData(remarks);
      } catch (err) {
        console.error('Error fetching table data:', err);
        setError('Failed to load table data');
      } finally {
        setLoading(false);
      }
    };

    if (tableName) {
      fetchTableData();
    }
  }, [tableName]);

  const formatTableName = (tableName) => {
    if (!tableName) return '';
    const parts = tableName.split('_');
    if (parts.length >= 3) {
      const cowId = `${parts[0].toUpperCase()}_${parts[1]}`;
      const name = parts[2].charAt(0).toUpperCase() + parts[2].slice(1);
      return { cowId, name };
    }
    return { cowId: tableName, name: tableName };
  };

  const { cowId, name } = formatTableName(tableName);

  if (!tableName) {
    return (
      <div className="table-data">
        <div className="table-data-placeholder">
          <h2>Select a Cow Table</h2>
          <p>Click on a cow card from the sidebar to view its data</p>
        </div>
      </div>
    );
  }

  return (
    <div className="table-data">
      <div className="table-data-header">
        <div className="table-data-title">
          <h2>{name}</h2>
          <span className="cow-id-badge">{cowId}</span>
        </div>
        <div className="header-actions">
          {remarkData.length > 0 && (
            <button 
              className="notification-button" 
              onClick={() => setShowRemarkModal(true)}
              title={`${remarkData.length} remark(s) available`}
            >
              🔔 {remarkData.length}
            </button>
          )}
          <button className="close-button" onClick={onClose}>
            ×
          </button>
        </div>
      </div>
      
      <div className="table-data-content">
        {loading && (
          <div className="loading-state">Loading data...</div>
        )}
        
        {error && (
          <div className="error-state">{error}</div>
        )}
        
        {!loading && !error && data.length === 0 && (
          <div className="no-data-state">No data found for this table</div>
        )}
        
        {!loading && !error && data.length > 0 && (
          <>
            <div className="data-table-container">
              <div className="data-summary">
                <span>Total Records: {data.length}</span>
                <span>Last Updated: {data[0]?.last_update ? new Date(data[0].last_update).toLocaleString() : 'N/A'}</span>
              </div>
              
              <div className="data-table">
                <table>
                  <thead>
                    <tr>
                      <th>Record ID</th>
                      <th>ID</th>
                      <th>Name</th>
                      <th>Breed</th>
                      <th>Age</th>
                      <th>NFC Tag</th>
                      <th>Health</th>
                      <th>Temperature</th>
                      <th>Milk Yield (L)</th>
                      <th>Last Vaccinated</th>
                      <th>Next Vaccination</th>
                      <th>Owner Name</th>
                      <th>Owner Address</th>
                      <th>Owner Phone</th>
                      <th>ESP32 ID</th>
                      <th>ESP32 Status</th>
                      <th>Last Update</th>
                    </tr>
                  </thead>
                  <tbody>
                    {data.map((record) => (
                      <tr key={record.record_id}>
                        <td>{record.record_id}</td>
                        <td>{record.id}</td>
                        <td>{record.name}</td>
                        <td>{record.breed}</td>
                        <td>{record.age}</td>
                        <td>{record.nfc_tag}</td>
                        <td>
                          <span className={`health-status health-${record.health?.toLowerCase()}`}>
                            {record.health}
                          </span>
                        </td>
                        <td>{record.temperature ? `${record.temperature}°C` : 'N/A'}</td>
                        <td>{record.milk_yield ? `${record.milk_yield}L` : 'N/A'}</td>
                        <td>{record.last_vaccinated_date ? new Date(record.last_vaccinated_date).toLocaleDateString() : 'N/A'}</td>
                        <td>{record.next_vaccination_date ? new Date(record.next_vaccination_date).toLocaleDateString() : 'N/A'}</td>
                        <td>{record.owner_name || 'N/A'}</td>
                        <td className="address-cell">{record.owner_address || 'N/A'}</td>
                        <td>{record.owner_phone || 'N/A'}</td>
                        <td>{record.esp32_id}</td>
                        <td>
                          <span className={`esp32-status status-${record.esp32_status?.toLowerCase()}`}>
                            {record.esp32_status}
                          </span>
                        </td>
                        <td>{record.last_update ? new Date(record.last_update).toLocaleString() : 'N/A'}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </div>
            
            <DataVisualization data={data} />
          </>
        )}
      </div>
      
      {/* Remark Modal */}
      {showRemarkModal && (
        <div className="modal-overlay" onClick={() => setShowRemarkModal(false)}>
          <div className="modal-content" onClick={(e) => e.stopPropagation()}>
            <div className="modal-header">
              <h3>Remarks for {name} ({cowId})</h3>
              <button 
                className="modal-close-button" 
                onClick={() => setShowRemarkModal(false)}
              >
                ×
              </button>
            </div>
            <div className="modal-body">
              {remarkData.length === 0 ? (
                <p>No remarks available.</p>
              ) : (
                <div className="remarks-list">
                  {remarkData.map((record, index) => (
                    <div key={record.record_id} className="remark-item">
                      <div className="remark-header">
                        <span className="record-id">Record #{record.record_id}</span>
                        <span className="remark-date">
                          {record.last_update ? new Date(record.last_update).toLocaleString() : 'N/A'}
                        </span>
                      </div>
                      <div className="remark-text">{record.remark}</div>
                    </div>
                  ))}
                </div>
              )}
            </div>
          </div>
        </div>
      )}
    </div>
  );
};

export default TableData;
