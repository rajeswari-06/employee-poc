# Full Stack Employee Management System

A beautiful, modern full-stack employee management system built with React frontend and Node.js GraphQL backend. Features a creative, professional design with smooth animations and an intuitive user interface.

## Features

### Frontend
- **Creative Login/Signup**: Beautiful unified authentication page with tabbed interface
- **Hamburger Menu**: Elegant collapsible sidebar with one-level deep sub-menus and smooth animations
- **Horizontal Menu**: Modern top navigation bar with gradient styling
- **Grid View**: Beautiful 10-column grid layout with sorting, pagination, and hover effects
- **Tile View**: Stunning card-based tile layout with gradient borders and animations
- **Detail View**: Expanded view with beautiful sections and smooth transitions
- **View Toggle**: Seamless switching between grid and tile views
- **Action Buttons**: Context menu with edit, flag, and delete options on each tile
- **Modern Design**: Creative gradients, animations, and professional styling throughout

### Backend
- **GraphQL API**: Complete GraphQL implementation with Apollo Server
- **Authentication**: JWT-based authentication system
- **Authorization**: Role-based access control (Admin/Employee)
- **CRUD Operations**: Create, read, update, and delete employees
- **Pagination & Sorting**: Efficient data pagination and sorting
- **Performance Optimizations**: DataLoader, caching, query complexity analysis
- **Public API Integration**: Fetches employee data from RandomUser API

## Tech Stack

### Backend
- Node.js
- Express
- Apollo Server (GraphQL)
- PostgreSQL
- Sequelize ORM
- JWT Authentication
- DataLoader for performance

### Frontend
- React 18
- Vite
- Apollo Client
- React Router
- CSS3 (Modern styling)

## Prerequisites

- Node.js (v16 or higher)
- PostgreSQL (v12 or higher)
- npm or yarn

## Setup Instructions

### 1. Database Setup

Create a PostgreSQL database:

```sql
CREATE DATABASE employee_db;
```

Update the database connection in `backend/.env`:

```env
DATABASE_URL=postgresql://username:password@localhost:5432/employee_db
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
PORT=4000
```

### 2. Backend Setup

```bash
cd backend
npm install
npm run seed  # Seed the database with sample data
npm run dev   # Start the development server
```

The GraphQL server will be available at `http://localhost:4000/graphql`

### 3. Frontend Setup

```bash
cd frontend
npm install
npm run dev   # Start the development server
```

The frontend will be available at `http://localhost:5173` (Vite default port)

## Default Credentials

After seeding the database, you can use these credentials:

- **Admin**: 
  - Email: `admin@example.com`
  - Password: `admin123`

- **Employee**: 
  - Email: `employee@example.com`
  - Password: `employee123`

## GraphQL API

### Queries

```graphql
# Get all employees with pagination and filters
query GetEmployees($page: Int, $limit: Int, $sortBy: String, $sortOrder: String) {
  employees(page: $page, limit: $limit, sortBy: $sortBy, sortOrder: $sortOrder) {
    employees {
      id
      name
      age
      class
      subjects
      attendance
      email
      phone
      department
      position
    }
    pagination {
      total
      page
      limit
      totalPages
      hasNextPage
      hasPreviousPage
    }
  }
}

# Get single employee
query GetEmployee($id: ID!) {
  employee(id: $id) {
    id
    name
    age
    class
    subjects
    attendance
    email
    phone
    address
    department
    position
  }
}
```

### Mutations

```graphql
# Login
mutation Login($email: String!, $password: String!) {
  login(email: $email, password: $password) {
    token
    user {
      id
      email
      role
    }
  }
}

# Add Employee (Admin only)
mutation AddEmployee($input: EmployeeInput!) {
  addEmployee(input: $input) {
    id
    name
    age
    class
    subjects
    attendance
  }
}

# Update Employee
mutation UpdateEmployee($id: ID!, $input: EmployeeInput!) {
  updateEmployee(id: $id, input: $input) {
    id
    name
    age
  }
}

# Delete Employee (Admin only)
mutation DeleteEmployee($id: ID!) {
  deleteEmployee(id: $id)
}
```

## Project Structure

```
full-stack-skill-set/
├── backend/
│   ├── src/
│   │   ├── schema/          # GraphQL schema and resolvers
│   │   ├── models/          # Database models
│   │   ├── db/             # Database connection
│   │   ├── middleware/     # Auth and role checking
│   │   ├── utils/          # Utilities (pagination, performance)
│   │   ├── services/       # Business logic
│   │   ├── data/           # Seed data script
│   │   └── server.js       # Server entry point
│   └── package.json
├── frontend/
│   ├── src/
│   │   ├── components/     # React components
│   │   ├── context/        # Auth context
│   │   ├── graphql/        # GraphQL queries and mutations
│   │   ├── utils/          # Apollo Client setup
│   │   ├── styles/         # CSS files
│   │   └── App.jsx         # Main app component
│   └── package.json
└── README.md
```

## Performance Optimizations

1. **DataLoader**: Prevents N+1 query problems
2. **Query Complexity Analysis**: Limits complex queries
3. **Response Caching**: Caches frequently accessed data
4. **Database Indexing**: Indexes on frequently queried fields
5. **Pagination**: Efficient data loading

## Role-Based Access Control

- **Admin**: Full CRUD access to all employees
- **Employee**: Read-only access, limited update (attendance only)

## Design Features

- **Modern UI/UX**: Creative gradient designs, smooth animations, and professional styling
- **Responsive Design**: Fully responsive across all device sizes
- **Smooth Animations**: Fade-in effects, hover transitions, and interactive elements
- **Beautiful Color Scheme**: Purple gradient theme with modern aesthetics
- **Professional Typography**: Clean, readable fonts with proper hierarchy
- **Interactive Elements**: Hover effects, transitions, and engaging user interactions

## Deployment

### Backend Deployment (Railway/Heroku)

1. Set environment variables:
   - `DATABASE_URL`: Your PostgreSQL connection string
   - `JWT_SECRET`: A secure random string
   - `PORT`: Server port (usually set automatically)
   - `NODE_ENV`: `production`

2. Deploy using the Procfile:
   ```
   web: node src/server.js
   ```

### Frontend Deployment (Vercel/Netlify)

1. Set environment variable:
   - `VITE_GRAPHQL_URL`: Your deployed backend GraphQL endpoint

2. Build command:
   ```bash
   npm run build
   ```

3. Deploy the `dist` folder

## Live Demo

- **Frontend**: [Add your deployed frontend URL here]
- **Backend**: [Add your deployed backend URL here]
- **GitHub**: [Add your GitHub repository URL here]

## Screenshots

The application features:
- Beautiful gradient login page with sign up/sign in toggle
- Modern hamburger menu with smooth animations
- Elegant grid view with sortable columns
- Stunning tile view with hover effects
- Detailed employee view with organized sections

## License

ISC


