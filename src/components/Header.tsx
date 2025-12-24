import { Link, useNavigate } from 'react-router-dom';
import { ShoppingCart, Search, Menu, Moon, Sun, User } from 'lucide-react';
import { useAppContext } from '../context/AppContext';
import { supabase } from '../lib/supabase';
import { useState } from 'react';

interface HeaderProps {
  onSearch: (query: string) => void;
}

export default function Header({ onSearch }: HeaderProps) {
  const { state, dispatch } = useAppContext();
  const navigate = useNavigate();
  const [searchQuery, setSearchQuery] = useState('');
  const [showMenu, setShowMenu] = useState(false);

  const cartItemsCount = state.cart.reduce((sum, item) => sum + item.quantity, 0);

  const handleSignOut = async () => {
    await supabase.auth.signOut();
    navigate('/');
  };

  const handleSearch = (e: React.FormEvent) => {
    e.preventDefault();
    onSearch(searchQuery);
  };

  return (
    <header className="bg-gray-900 dark:bg-black text-white sticky top-0 z-50">
      <div className="max-w-7xl mx-auto px-4">
        <div className="flex items-center justify-between py-3">
          <Link to="/" className="flex items-center gap-2">
            <ShoppingCart className="w-8 h-8" />
            <span className="text-2xl font-bold">ShopZone</span>
          </Link>

          <form onSubmit={handleSearch} className="hidden md:flex flex-1 max-w-2xl mx-8">
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder="Search products..."
              className="flex-1 px-4 py-2 rounded-l-md text-gray-900 focus:outline-none"
            />
            <button
              type="submit"
              className="bg-orange-500 hover:bg-orange-600 px-6 py-2 rounded-r-md"
            >
              <Search className="w-5 h-5" />
            </button>
          </form>

          <div className="flex items-center gap-4">
            <button
              onClick={() => dispatch({ type: 'TOGGLE_DARK_MODE' })}
              className="p-2 hover:bg-gray-800 rounded-full"
            >
              {state.darkMode ? <Sun className="w-5 h-5" /> : <Moon className="w-5 h-5" />}
            </button>

            {state.user ? (
              <div className="relative hidden md:block">
                <button
                  onClick={() => setShowMenu(!showMenu)}
                  className="flex items-center gap-2 hover:bg-gray-800 px-3 py-2 rounded"
                >
                  <User className="w-5 h-5" />
                  <span className="text-sm">{state.user.email?.split('@')[0]}</span>
                </button>
                {showMenu && (
                  <div className="absolute right-0 mt-2 w-48 bg-white dark:bg-gray-800 text-gray-900 dark:text-white rounded-md shadow-lg py-1">
                    <button
                      onClick={handleSignOut}
                      className="block w-full text-left px-4 py-2 hover:bg-gray-100 dark:hover:bg-gray-700"
                    >
                      Sign Out
                    </button>
                  </div>
                )}
              </div>
            ) : (
              <Link
                to="/login"
                className="hidden md:flex items-center gap-2 hover:bg-gray-800 px-3 py-2 rounded"
              >
                <User className="w-5 h-5" />
                <span className="text-sm">Sign In</span>
              </Link>
            )}

            <Link to="/cart" className="relative hover:bg-gray-800 p-2 rounded-full">
              <ShoppingCart className="w-6 h-6" />
              {cartItemsCount > 0 && (
                <span className="absolute -top-1 -right-1 bg-orange-500 text-white text-xs font-bold rounded-full w-5 h-5 flex items-center justify-center">
                  {cartItemsCount}
                </span>
              )}
            </Link>

            <button className="md:hidden" onClick={() => setShowMenu(!showMenu)}>
              <Menu className="w-6 h-6" />
            </button>
          </div>
        </div>

        <form onSubmit={handleSearch} className="md:hidden pb-3">
          <div className="flex">
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder="Search products..."
              className="flex-1 px-4 py-2 rounded-l-md text-gray-900 focus:outline-none"
            />
            <button
              type="submit"
              className="bg-orange-500 hover:bg-orange-600 px-6 py-2 rounded-r-md"
            >
              <Search className="w-5 h-5" />
            </button>
          </div>
        </form>
      </div>

      {showMenu && (
        <div className="md:hidden bg-gray-800 py-2">
          {state.user ? (
            <>
              <div className="px-4 py-2 text-sm">{state.user.email}</div>
              <button
                onClick={handleSignOut}
                className="block w-full text-left px-4 py-2 hover:bg-gray-700"
              >
                Sign Out
              </button>
            </>
          ) : (
            <Link
              to="/login"
              className="block px-4 py-2 hover:bg-gray-700"
              onClick={() => setShowMenu(false)}
            >
              Sign In
            </Link>
          )}
        </div>
      )}
    </header>
  );
}
