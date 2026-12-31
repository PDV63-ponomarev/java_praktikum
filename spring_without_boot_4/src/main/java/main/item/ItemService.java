package main.item;

import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ItemService {

    private final ItemRepository itemRepository;

    public ItemService(ItemRepository itemRepository) {
        this.itemRepository = itemRepository;
    }

    public List<Item> findByUserId(long userId) {
        return itemRepository.findByUserId(userId);
    }

    public Item addItem(long userId, Item item) {
        item.setUserId(userId);
        return itemRepository.save(item);
    }

    public void deleteItem(long userId, long itemId) {
        itemRepository.deleteByUserId(userId, itemId);
    }
}