# Agritech Insights Dashboard

A comprehensive dashboard application for agritech insights and research management, built with modern web technologies.

## 🚀 Features

### Authentication & Security
- **Secure Login System**: Protected access to dashboard features
- **User Management**: Three predefined user accounts with different roles
  - **Admin**: Username: `Sagar`, Password: `Sagardashboard`
  - **Manager**: Username: `User1`, Password: `Insightdashboard`
  - **Analyst**: Username: `User2`, Password: `User2`
- **Session Persistence**: Automatic login state management
- **Role-based Access**: Different user roles for demonstration

### Core Dashboard Sections

#### 1. **Product Insights**
- Product performance metrics and KPIs
- Feature adoption rates and user engagement
- Product roadmap timeline view
- A/B testing results visualization
- Revenue and growth metrics per product
- Customer feedback aggregation and sentiment analysis

#### 2. **User Research Hub**
- User persona profiles with demographic data
- Journey mapping visualizations
- Usability testing results and insights
- User interview notes and recordings management
- Survey responses and analytics
- Behavioral analytics and heatmaps

#### 3. **Market Research Intelligence**
- Competitive landscape analysis
- Market size and growth projections
- Industry trend tracking
- Customer segmentation analysis
- Pricing analysis and benchmarking
- SWOT analysis visualization

#### 4. **General Insights Repository**
- Cross-functional insights library
- Tagging and categorization system
- Search and filtering capabilities
- Insight templates and frameworks
- Collaboration tools for team annotations
- Export capabilities (PDF, CSV, presentations)

#### 5. **Agritech News & Updates**
- Daily/weekly news feed from agritech sources
- RSS feed integration for industry publications
- News categorization (technology, policy, funding, research)
- Bookmark and save functionality
- AI-powered news summarization
- Trend detection from news patterns

## 🛠️ Technology Stack

- **Frontend**: Next.js 14, React 18, TypeScript
- **Styling**: Tailwind CSS with custom design system
- **Icons**: Lucide React
- **Charts**: Recharts (ready for integration)
- **State Management**: React hooks and local state
- **Build Tool**: Next.js built-in bundler
- **Package Manager**: npm

## 📁 Project Structure

```
agritech-dashboard/
├── src/
│   ├── app/
│   │   ├── globals.css          # Global styles and Tailwind imports
│   │   ├── layout.tsx           # Root layout component
│   │   └── page.tsx             # Main dashboard page
│   ├── components/
│   │   ├── Login.tsx                # Authentication login form
│   │   ├── ProtectedRoute.tsx       # Route protection wrapper
│   │   ├── DashboardOverview.tsx    # Dashboard overview with metrics
│   │   ├── ProductInsights.tsx      # Product insights and metrics
│   │   ├── UserResearchHub.tsx      # User research management
│   │   ├── MarketResearch.tsx       # Market research and competitive analysis
│   │   ├── InsightsRepository.tsx   # Insights library and collaboration
│   │   └── NewsUpdates.tsx          # News feed and updates
│   ├── contexts/
│   │   └── AuthContext.tsx          # Authentication context and state
│   ├── data/
│   │   └── sampleData.ts        # Comprehensive sample data
│   ├── lib/
│   │   └── utils.ts             # Utility functions and helpers
│   └── types/
│       └── index.ts             # TypeScript type definitions
├── package.json                 # Dependencies and scripts
├── tailwind.config.js          # Tailwind CSS configuration
├── tsconfig.json               # TypeScript configuration
└── README.md                   # Project documentation
```

## 🚀 Getting Started

### Prerequisites

- Node.js 18+ 
- npm or yarn

### Authentication

The dashboard includes a built-in authentication system with three demo user accounts:

1. **Admin Access** (Sagar)
   - Username: `Sagar`
   - Password: `Sagardashboard`
   - Full access to all dashboard features

2. **Manager Access** (User1)
   - Username: `User1`
   - Password: `Insightdashboard`
   - Access to most dashboard features

3. **Analyst Access** (User2)
   - Username: `User2`
   - Password: `User2`
   - Basic dashboard access

**Note**: These are demo credentials for development purposes. In production, implement proper authentication with secure password hashing and database storage.

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd agritech-dashboard
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Run the development server**
   ```bash
   npm run dev
   ```

4. **Open your browser**
   Navigate to [http://localhost:3000](http://localhost:3000)

### Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run start` - Start production server
- `npm run lint` - Run ESLint

## 🎨 Design System

### Color Palette

- **Primary**: Blue shades for main actions and branding
- **Success**: Green shades for positive metrics and actions
- **Warning**: Yellow/Orange shades for caution and pending items
- **Danger**: Red shades for errors and critical actions
- **Neutral**: Gray shades for text, borders, and backgrounds

### Components

- **Cards**: Consistent card design with shadows and borders
- **Buttons**: Primary and secondary button styles
- **Forms**: Input fields with focus states and validation
- **Tables**: Responsive data tables with hover effects
- **Badges**: Status indicators and category tags

### Dark Mode

The dashboard includes a complete dark mode implementation with:
- Toggle button in the header
- CSS custom properties for color schemes
- Consistent theming across all components

## 📊 Sample Data

The dashboard includes realistic sample data for:

- **10 Product Metrics** - Various agritech products with performance data
- **4 A/B Test Results** - Testing scenarios and outcomes
- **5 Product Roadmap Items** - Feature development timeline
- **4 User Personas** - Detailed user profiles and characteristics
- **3 User Journey Stages** - Customer experience mapping
- **2 Usability Tests** - Research findings and recommendations
- **2 Survey Responses** - User feedback and sentiment
- **3 Competitors** - Competitive analysis with SWOT
- **3 Market Trends** - Industry insights and projections
- **3 Customer Segments** - Market segmentation data
- **3 General Insights** - Cross-functional knowledge
- **2 Insight Templates** - Structured frameworks
- **5 News Articles** - Recent agritech industry news

## 🔧 Customization

### Adding New Sections

1. Create a new component in `src/components/`
2. Add the section to the navigation in `src/app/page.tsx`
3. Update the routing logic
4. Add corresponding types in `src/types/index.ts`

### Modifying Data Structure

1. Update types in `src/types/index.ts`
2. Modify sample data in `src/data/sampleData.ts`
3. Update components to use new data structure

### Styling Changes

1. Modify `src/app/globals.css` for global styles
2. Update `tailwind.config.js` for theme customization
3. Use utility classes in components for specific styling

## 📱 Responsive Design

The dashboard is fully responsive with:
- Mobile-first approach
- Collapsible sidebar for mobile devices
- Responsive grid layouts
- Touch-friendly interactions
- Optimized for all screen sizes

## 🔍 Search and Filtering

Each section includes:
- **Search functionality** across relevant data
- **Category filters** for organized viewing
- **Status filters** for workflow management
- **Date range filtering** for temporal analysis
- **Tag-based filtering** for cross-referencing

## 📤 Export and Integration

- **Data Export**: CSV, PDF, and presentation formats
- **API Ready**: Structured for easy backend integration
- **Real-time Updates**: Prepared for WebSocket integration
- **External Links**: Direct links to source materials

## 🚀 Future Enhancements

### Planned Features
- **Real-time Data**: WebSocket integration for live updates
- **Advanced Charts**: Interactive data visualizations with Recharts
- **User Authentication**: Role-based access control
- **Collaboration Tools**: Real-time commenting and sharing
- **Mobile App**: React Native companion app
- **API Integration**: Connect to external data sources
- **Machine Learning**: AI-powered insights and recommendations

### Technical Improvements
- **Performance**: Code splitting and lazy loading
- **Testing**: Unit and integration tests
- **PWA**: Progressive web app capabilities
- **Offline Support**: Service worker implementation
- **Internationalization**: Multi-language support

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation

## 🙏 Acknowledgments

- Built with Next.js and React
- Styled with Tailwind CSS
- Icons from Lucide React
- Sample data represents realistic agritech scenarios

---

**Built with ❤️ for the Agritech Community**
