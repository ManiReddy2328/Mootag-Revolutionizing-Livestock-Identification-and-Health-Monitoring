import React from 'react';
import {
  ComposedChart,
  Line,
  Area,
  Bar,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer
} from 'recharts';
import './DataVisualization.css';

const DataVisualization = ({ data }) => {
  if (!data || data.length === 0) {
    return (
      <div className="visualization-card">
        <div className="visualization-header">
          <h3>Data Visualization</h3>
        </div>
        <div className="no-data-visualization">
          <p>No data available to visualize</p>
        </div>
      </div>
    );
  }

  // Prepare data for the chart
  // Extract numeric values and format for visualization
  const chartData = data.map((record, index) => ({
    recordId: record.record_id || index + 1,
    temperature: parseFloat(record.temperature) || 0,
    age: parseInt(record.age) || 0,
    milkYield: parseFloat(record.milk_yield) || 0,
    // Create a numeric health value for visualization
    healthValue: record.health === 'Healthy' ? 100 : 
                 record.health === 'Monitoring' ? 75 : 
                 record.health === 'Pregnant' ? 85 : 
                 record.health === 'Sick' ? 30 : 50,
    // ESP32 status as numeric
    statusValue: record.esp32_status === 'Online' ? 100 : 
                 record.esp32_status === 'Offline' ? 0 : 
                 record.esp32_status === 'Maintainance' ? 50 : 25,
    name: record.name || `Record ${index + 1}`,
  }));

  // Custom tooltip
  const CustomTooltip = ({ active, payload, label }) => {
    if (active && payload && payload.length) {
      const data = payload[0].payload;
      return (
        <div className="custom-tooltip">
          <p className="label">{`${data.name} (Record #${label})`}</p>
          <p className="temperature">{`Temperature: ${data.temperature}°C`}</p>
          <p className="age">{`Age: ${data.age} years`}</p>
          <p className="milk-yield">{`Milk Yield: ${data.milkYield}L`}</p>
          <p className="health">{`Health Score: ${data.healthValue}%`}</p>
          <p className="status">{`Device Status: ${data.statusValue}%`}</p>
        </div>
      );
    }
    return null;
  };

  return (
    <div className="visualization-card">
      <div className="visualization-header">
        <h3>Data Visualization</h3>
        <div className="chart-legend-info">
          <span className="legend-item">
            <span className="legend-dot temperature-dot"></span>
            Temperature (°C)
          </span>
          <span className="legend-item">
            <span className="legend-dot milk-yield-dot"></span>
            Milk Yield (L)
          </span>
          <span className="legend-item">
            <span className="legend-dot health-dot"></span>
            Health Score
          </span>
          <span className="legend-item">
            <span className="legend-dot age-dot"></span>
            Age (years)
          </span>
          <span className="legend-item">
            <span className="legend-dot status-dot"></span>
            Device Status
          </span>
        </div>
      </div>
      <div className="visualization-content">
        <ResponsiveContainer width="100%" height="100%">
          <ComposedChart
            data={chartData}
            margin={{
              top: 20,
              right: 30,
              bottom: 20,
              left: 20,
            }}
          >
            <CartesianGrid strokeDasharray="3 3" stroke="#e0e0e0" />
            <XAxis 
              dataKey="recordId" 
              label={{ value: 'Record ID', position: 'insideBottom', offset: -10 }}
              tick={{ fontSize: 12 }}
            />
            <YAxis 
              label={{ value: 'Values', angle: -90, position: 'insideLeft' }}
              tick={{ fontSize: 12 }}
            />
            <Tooltip content={<CustomTooltip />} />
            
            {/* Area for Health Score */}
            <Area
              type="monotone"
              dataKey="healthValue"
              fill="#a7f3d0"
              stroke="#10b981"
              fillOpacity={0.3}
              name="Health Score"
            />
            
            {/* Bar for Age */}
            <Bar
              dataKey="age"
              fill="#93c5fd"
              name="Age (years)"
              barSize={20}
            />
            
            {/* Line for Temperature */}
            <Line
              type="monotone"
              dataKey="temperature"
              stroke="#ef4444"
              strokeWidth={3}
              dot={{ r: 5, fill: '#ef4444' }}
              activeDot={{ r: 7 }}
              name="Temperature (°C)"
            />
            
            {/* Line for Milk Yield */}
            <Line
              type="monotone"
              dataKey="milkYield"
              stroke="#059669"
              strokeWidth={2}
              dot={{ r: 4, fill: '#059669' }}
              activeDot={{ r: 6 }}
              name="Milk Yield (L)"
            />
            
            {/* Line for Device Status */}
            <Line
              type="monotone"
              dataKey="statusValue"
              stroke="#8b5cf6"
              strokeWidth={2}
              strokeDasharray="5 5"
              dot={{ r: 4, fill: '#8b5cf6' }}
              name="Device Status"
            />
          </ComposedChart>
        </ResponsiveContainer>
      </div>
    </div>
  );
};

export default DataVisualization;

