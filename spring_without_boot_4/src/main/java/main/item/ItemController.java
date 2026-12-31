package main.item;

import org.springframework.web.bind.annotation.*;

import java.util.List;

public class ItemController {

    private final ItemService itemService;

    public ItemController(ItemService itemService) {
        this.itemService = itemService;
    }

    @GetMapping
    public List<Item> getUserItems(@RequestHeader("X-Later-User-Id") long userId) {
        return itemService.findByUserId(userId);
    }

    @PostMapping
    public Item addItem(@RequestHeader("X-Later-User-Id") long userId,
                        @RequestBody Item item) {
        return itemService.addItem(userId, item);
    }

    @DeleteMapping("/{itemId}")
    public void deleteItem(@RequestHeader("X-Later-User-Id") long userId,
                           @PathVariable long itemId) {
        itemService.deleteItem(userId, itemId);
    }
}