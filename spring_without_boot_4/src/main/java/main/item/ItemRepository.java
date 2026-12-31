package main.item;

import java.util.List;

public class ItemRepository {

    List<Item> findByUserId(long userId);

    Item save(Item item);

    void deleteByUserId(long userId, long itemId);
}
