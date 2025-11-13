import React, { useState } from 'react';
import './App.css';
import logo from './assets/logo.png';
import Sidebar from './components/Sidebar';
import TableData from './components/TableData';

function App() {
  const [selectedTable, setSelectedTable] = useState(null);
  const [currentPage, setCurrentPage] = useState('home');

  const handleTableSelect = (tableName) => {
    setSelectedTable(tableName);
  };

  const handleCloseTable = () => {
    setSelectedTable(null);
  };

  const handleHomeClick = () => {
    setSelectedTable(null);
    setCurrentPage('home');
  };

  const handleContactVetClick = () => {
    setCurrentPage('contact');
    setSelectedTable(null);
  };

  return (
    <div className="App">
      <header className="App-header">
        <div className="header-left">
          <img src={logo} alt="MooTag Logo" className="App-logo" />
          <h1>MooTag</h1>
        </div>
        <div className={`header-right ${currentPage === 'home' ? 'home-active' : currentPage === 'contact' ? 'contact-active' : ''}`}>
          <span 
            className={`header-option ${currentPage === 'home' ? 'active' : ''}`} 
            onClick={handleHomeClick}
          >
            Home
          </span>
          <span 
            className={`header-option ${currentPage === 'contact' ? 'active' : ''}`} 
            onClick={handleContactVetClick}
          >
            Contact Veterinarian
          </span>
        </div>
      </header>
      <div className="App-body">
        <Sidebar onTableSelect={handleTableSelect} />
        <main className="main-content">
          {currentPage === 'home' && (
            <TableData tableName={selectedTable} onClose={handleCloseTable} />
          )}
          {currentPage === 'contact' && (
            <div className="contact-page">
              <div className="contact-header">
                <h2>Contact Veterinarian</h2>
                <p>Find trusted veterinary services for your livestock</p>
              </div>
              
              <div className="veterinary-grid">
                <div className="vet-card">
                  <div className="vet-image">
                    <div className="vet-placeholder">🏥</div>
                  </div>
                  <div className="vet-content">
                    <div className="vet-header">
                      <h3>Bubbles PetSpa</h3>
                      <div className="vet-rating">
                        <span className="stars">⭐⭐⭐⭐⭐</span>
                        <span className="rating-text">4.8 (127 reviews)</span>
                      </div>
                    </div>
                    <div className="vet-tag trending">Top Search</div>
                    <div className="vet-details">
                      <p className="vet-address">📍 Nandadeep Compound, Nexa Showroom-575008</p>
                      <p className="vet-hours">🕒 Mon-Fri: 8:00 AM - 6:00 PM</p>
                      <p className="vet-specialty">🐄 Specializes in Large Animal Care</p>
                      <p className="vet-website">🌐 <a href="https://jsdl.in/DT-42YMIE2M22Q" target="_blank" rel="noopener noreferrer">Visit Website</a></p>
                    </div>
                    <div className="vet-actions">
                      <div className="phone-number">📞 07947116079</div>
                    </div>
                  </div>
                </div>

                <div className="vet-card">
                  <div className="vet-image">
                    <div className="vet-placeholder">🏥</div>
                  </div>
                  <div className="vet-content">
                    <div className="vet-header">
                      <h3>Prem Chaya City Veterinary Unit</h3>
                      <div className="vet-rating">
                        <span className="stars">⭐⭐⭐⭐⭐</span>
                        <span className="rating-text">4.9 (89 reviews)</span>
                      </div>
                    </div>
                    <div className="vet-tag responsive">Trending</div>
                    <div className="vet-details">
                      <p className="vet-address">📍 Shetty Mahal, Opposite Marigudi Temple, Urwa-575006</p>
                      <p className="vet-hours">🕒 24/7 Emergency Services Available</p>
                      <p className="vet-specialty">🐄 15+ Years in Healthcare</p>
                      <p className="vet-website">🌐 <a href="https://jsdl.in/DT-42QDUFEW" target="_blank" rel="noopener noreferrer">Visit Website</a></p>
                    </div>
                    <div className="vet-actions">
                      <div className="phone-number">📞 07947144900</div>
                    </div>
                  </div>
                </div>

                <div className="vet-card">
                  <div className="vet-image">
                    <div className="vet-placeholder">🏥</div>
                  </div>
                  <div className="vet-content">
                    <div className="vet-header">
                      <h3>Letz Groom Pet Spa</h3>
                      <div className="vet-rating">
                        <span className="stars">⭐⭐⭐⭐⭐</span>
                        <span className="rating-text">4.7 (156 reviews)</span>
                      </div>
                    </div>
                    <div className="vet-tag trending">Responsive</div>
                    <div className="vet-details">
                      <p className="vet-address">📍 Opposite Marigud Temple, Urwa Road, Urwa-575006</p>
                      <p className="vet-hours">🕒 Tue-Sat: 9:00 AM - 7:00 PM</p>
                      <p className="vet-specialty">🐄 Comprehensive Animal Care</p>
                      <p className="vet-website">🌐 <a href="https://jsdl.in/DT-42I6UQUI2IE" target="_blank" rel="noopener noreferrer">Visit Website</a></p>
                    </div>
                    <div className="vet-actions">
                      <div className="phone-number">📞 07947142887</div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          )}
        </main>
      </div>
    </div>
  );
}

export default App;
