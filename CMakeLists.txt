cmake_minimum_required(VERSION 3.16)
project(YurOTS VERSION 0.9.4d LANGUAGES CXX)

# C++ Standard
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Compiler flags
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -Wextra -Wpedantic")
set(CMAKE_CXX_FLAGS_DEBUG "-g -O0 -DDEBUG")
set(CMAKE_CXX_FLAGS_RELEASE "-O3 -DNDEBUG")

# Windows-specific settings
if(WIN32)
    # Use ws2_32 instead of wsock32 (Winsock 2)
    set(WS2_LIBRARY ws2_32)

    # MSVC-specific options
    if(MSVC)
        # Set proper C++ standard and warning levels for MSVC
        set(CMAKE_CXX_STANDARD 17)
        set(CMAKE_CXX_STANDARD_REQUIRED ON)
        set(CMAKE_CXX_EXTENSIONS OFF)

        # Enable warnings and treat warnings as errors
        set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} /W4 /permissive-")
        set(CMAKE_CXX_FLAGS_DEBUG "${CMAKE_CXX_FLAGS_DEBUG} /Od /Zi /DDEBUG")
        set(CMAKE_CXX_FLAGS_RELEASE "${CMAKE_CXX_FLAGS_RELEASE} /O2 /DNDEBUG")

        # Runtime library settings (static runtime for easier distribution)
        set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")

        # Windows-specific definitions
        set(OTSERVE_DEFINES ${OTSERVE_DEFINES}
            WIN32
            _WIN32
            _WIN32_WINNT=0x0601
            NOMINMAX
            WINVER=0x0601
        )
    endif()
endif()

# Defines from original project
set(OTSERVE_DEFINES
    EXCEPTION_TRACER
    TLM_BUY_SELL
    TLM_SERVER_SAVE
    TLM_HOUSE_SYSTEM
    BDB_UTEVO_LUX
    WOLV_LOAD_NPC
    DBD_HOUSE_WINDOW
    TR_ANTI_AFK
    ELEM_VIP_LIST
    TR_SUMMONS
    TRS_GM_INVISIBLE
    TLM_SKULLS_PARTY
    BRN_EXIVA
    SD_BURST_ARROW
    BDB_REPLACE_SPEARS
    BDB_ITEM_LOOK
    SM_RELOAD_CONFIG
    JD_DEATH_LIST
    CT_EXANI_TERA
    CVS_DAY_CYCLE
    TJ_MONSTER_BLOOD
    JD_WANDS
    SM_SUMMON_ATTACK
    MSVC_EXCEPTION_TRACER
    __DEBUG_PLAYERS__
    YUR_CVS_MODS
    YUR_ICE_RAPIER
    YUR_AOL
    YUR_LOGIN_QUEUE
    YUR_MULTIPLIERS
    YUR_BOH
    YUR_NPC_EXT
    YUR_GUILD_SYSTEM
    YUR_CMD_EXT
    YUR_ITEM_EXT
    YUR_ACT_EXT
    YUR_NO_MONSTER_HEAL
    YUR_PVP_ARENA
    YUR_RINGS_AMULETS
    YUR_CONFIG_CAP
    YUR_FIGHT_MODE
    YUR_READABLES
    YUR_PROMOTION
    YUR_LEARN_SPELLS
    YUR_HEAL_EXHAUST
    YUR_SHUTDOWN
    YUR_ROOKGARD
    YUR_LIGHT_ITEM
    YUR_CLEAN_MAP
    YUR_GM_LOOK
    YUR_HIGH_LEVELS
    YUR_PREMIUM_PROMOTION
    YUR_INVISIBLE
    YUR_DRAINS
)

# Optional defines (can be enabled via CMake options)
option(ENABLE_SQL "Enable SQL database support" OFF)
option(ENABLE_SQL_MAP "Enable SQL map loader" OFF)

if(ENABLE_SQL)
    list(APPEND OTSERVE_DEFINES USE_SQL)
endif()

if(ENABLE_SQL_MAP)
    list(APPEND OTSERVE_DEFINES ENABLESQLMAPSUPPORT)
endif()

# Source files
set(SOURCES
    src/account.cpp
    src/actions.cpp
    src/allocator.cpp
    src/chat.cpp
    src/commands.cpp
    src/creature.cpp
    src/database.cpp
    src/exception.cpp
    src/fileloader.cpp
    src/game.cpp
    src/guilds.cpp
    src/houses.cpp
    src/ioaccount.cpp
    src/ioaccountxml.cpp
    src/iomapbin.cpp
    src/iomapotbm.cpp
    src/iomapxml.cpp
    src/ioplayer.cpp
    src/ioplayerxml.cpp
    src/item.cpp
    src/itemloader.cpp
    src/items.cpp
    src/logger.cpp
    src/loginqueue.cpp
    src/luascript.cpp
    src/magic.cpp
    src/map.cpp
    src/md5.cpp
    src/mdump.cpp
    src/monster.cpp
    src/monsters.cpp
    src/networkmessage.cpp
    src/npc.cpp
    src/otserv.cpp
    src/player.cpp
    src/position.cpp
    src/protocol.cpp
    src/protocol76.cpp
    src/pvparena.cpp
    src/readables.cpp
    src/scheduler.cpp
    src/spawn.cpp
    src/spells.cpp
    src/status.cpp
    src/summons.cpp
    src/thing.cpp
    src/tile.cpp
    src/tools.cpp
)

# Header files
set(HEADERS
    src/account.h
    src/actions.h
    src/allocator.h
    src/chat.h
    src/commands.h
    src/const76.h
    src/container.h
    src/creature.h
    src/database.h
    src/definitions.h
    src/exception.h
    src/fileloader.h
    src/game.h
    src/guilds.h
    src/houses.h
    src/ioaccount.h
    src/ioaccountxml.h
    src/iomap.h
    src/iomapbin.h
    src/iomapotbm.h
    src/iomapxml.h
    src/ioplayer.h
    src/ioplayerxml.h
    src/item.h
    src/itemloader.h
    src/items.h
    src/loginqueue.h
    src/luascript.h
    src/magic.h
    src/map.h
    src/md5.h
    src/mdump.h
    src/monster.h
    src/monsters.h
    src/networkmessage.h
    src/npc.h
    src/otsystem.h
    src/player.h
    src/position.h
    src/protocol.h
    src/protocol76.h
    src/pvparena.h
    src/readables.h
    src/scheduler.h
    src/spawn.h
    src/spells.h
    src/status.h
    src/summons.h
    src/tasks.h
    src/templates.h
    src/texcept.h
    src/thing.h
    src/tile.h
    src/tools.h
)

# Create executable
add_executable(yur.otserv ${SOURCES} ${HEADERS})

# Set defines
target_compile_definitions(yur.otserv PRIVATE ${OTSERVE_DEFINES})

# Include directories
target_include_directories(yur.otserv PRIVATE
    ${CMAKE_SOURCE_DIR}/src
)

# Linker flags and libraries
if(WIN32)
    target_link_libraries(yur.otserv PRIVATE
        ${WS2_LIBRARY}
    )
else()
    find_package(Threads REQUIRED)
    target_link_libraries(yur.otserv PRIVATE
        Threads::Threads
    )
endif()

# Required dependencies
find_package(Lua REQUIRED)
target_include_directories(yur.otserv PRIVATE ${LUA_INCLUDE_DIR})
target_link_libraries(yur.otserv PRIVATE ${LUA_LIBRARIES})

find_package(ZLIB REQUIRED)
target_link_libraries(yur.otserv PRIVATE ZLIB::ZLIB)

find_package(LibXml2 REQUIRED)
target_link_libraries(yur.otserv PRIVATE LibXml2::LibXml2)

# Post-build step to copy DLLs from lib/ to build output
if(WIN32)
    add_custom_command(TARGET yur.otserv POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_directory
        ${CMAKE_SOURCE_DIR}/lib
        $<TARGET_FILE_DIR:yur.otserv>
        COMMENT "Copying DLLs from lib/ to build output directory"
    )
endif()

# Optional SQL libraries
if(ENABLE_SQL)
    find_package(MySQL QUIET)
    if(MySQL_FOUND)
        target_link_libraries(yur.otserv PRIVATE MySQL::MySQL)
    endif()
endif()

# Install rules
install(TARGETS yur.otserv
    RUNTIME DESTINATION bin
)

# Copy data directory
install(DIRECTORY data/
    DESTINATION share/yurots
)

# Copy config file
install(FILES config.lua
    DESTINATION etc/yurots
)

# Print build info
message(STATUS "YurOTS Build Configuration:")
message(STATUS "  Version: ${PROJECT_VERSION}")
message(STATUS "  SQL Support: ${ENABLE_SQL}")
message(STATUS "  SQL Map Support: ${ENABLE_SQL_MAP}")