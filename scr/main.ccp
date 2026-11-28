#include <Geode/Geode.hpp>
#include <Geode/modify/GJGarageLayer.hpp>
#include <Geode/binding/GameManager.hpp>

using namespace geode::prelude;

class $modify(MyGarageLayer, GJGarageLayer) {
    bool init() {
        if (!GJGarageLayer::init()) return false;

        auto winSize = CCDirector::sharedDirector()->getWinSize();

        auto saveBtn = CCMenuItemSpriteExtra::create(
            ButtonSprite::create("Save", "goldFont.fnt", "GJ_button_01.png"),
            this, menu_selector(MyGarageLayer::onSave)
        );
        auto menu = CCMenu::create();
        menu->addChild(saveBtn);
        menu->setPosition({ winSize.width - 50, 50 });
        this->addChild(menu);

        auto loadBtn = CCMenuItemSpriteExtra::create(
            ButtonSprite::create("Load", "goldFont.fnt", "GJ_button_01.png"),
            this, menu_selector(MyGarageLayer::onLoad)
        );
        auto menu2 = CCMenu::create();
        menu2->addChild(loadBtn);
        menu2->setPosition({ winSize.width - 50, 100 });
        this->addChild(menu2);

        return true;
    }

    void onSave(CCObject*) {
        auto gm = GameManager::sharedState();
        Mod::get()->setSavedValue("cube", gm->m_playerFrame);
        Mod::get()->setSavedValue("ship", gm->m_playerShip);
        Mod::get()->setSavedValue("ball", gm->m_playerBall);
        Mod::get()->setSavedValue("ufo", gm->m_playerBird);
        Mod::get()->setSavedValue("wave", gm->m_playerDart);
        Mod::get()->setSavedValue("robot", gm->m_playerRobot);
        Mod::get()->setSavedValue("spider", gm->m_playerSpider);
        Mod::get()->setSavedValue("swing", gm->m_playerSwing);
        Mod::get()->setSavedValue("color1", gm->m_playerColor);
        Mod::get()->setSavedValue("color2", gm->m_playerColor2);
        Mod::get()->setSavedValue("glow", gm->m_playerGlowColor);

        FLAlertLayer::create("Успех", "Скин-сет сохранен!", "OK")->show();
    }

    void onLoad(CCObject*) {
        auto gm = GameManager::sharedState();
        gm->m_playerFrame = Mod::get()->getSavedValue("cube", gm->m_playerFrame);
        gm->m_playerShip = Mod::get()->getSavedValue("ship", gm->m_playerShip);
        gm->m_playerBall = Mod::get()->getSavedValue("ball", gm->m_playerBall);
        gm->m_playerBird = Mod::get()->getSavedValue("ufo", gm->m_playerBird);
        gm->m_playerDart = Mod::get()->getSavedValue("wave", gm->m_playerDart);
        gm->m_playerRobot = Mod::get()->getSavedValue("robot", gm->m_playerRobot);
        gm->m_playerSpider = Mod::get()->getSavedValue("spider", gm->m_playerSpider);
        gm->m_playerSwing = Mod::get()->getSavedValue("swing", gm->m_playerSwing);
        gm->m_playerColor = Mod::get()->getSavedValue("color1", gm->m_playerColor);
        gm->m_playerColor2 = Mod::get()->getSavedValue("color2", gm->m_playerColor2);
        gm->m_playerGlowColor = Mod::get()->getSavedValue("glow", gm->m_playerGlowColor);

        FLAlertLayer::create("Успех", "Скин-сет загружен!", "OK")->show();
    }
};