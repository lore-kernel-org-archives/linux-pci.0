Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505257;
	b=Ybpxv6ZbhZBpIxLto7JHLnSOAKwuWTLcic7EexJuGe9UWphxWmY31vb8BCQbbRD/rqwd
	 CGeE4kxvhlt3S3Cq/5obnO5o1rabjw5MXZcI0b8hPeyn/4BAXmEYnwSrZH9x4muxeDpQP
	 6GFMx1SSFptuPfHICeGTeMPNUkXii4FVZFkDVMcc7/BqBCVsztpyE5Xpk848yfYT1U9ne
	 6R0SIkHQ0dfGNyst+fz3IgH1jEmTtXVwV35OUZ/wo+aZPGK5meukgxIeKHs002qpljZ8B
	 9+qsVcxMmqWZ7GfWQKt36MpsYxDchHnC9YRPfxOpMf/hH7RG9y83TAeNsEN8a0MSJig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505257;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=9U4O1d81o0NIHuWZAQ4+NCJBZS4v+jOFRaIfayQCleE=;
	b=i5AIA5BbfZyRV6JOtzOYbK/pe5kL2smEl7uCWFW7ZRwReAT6CkNqC0qBxiZf9bscHKmY
	 lbR7B/DCc+pAZmgYkkYX3IN+5kkA7g0w+POxlvGYMJ2O3v511Uo2PFOLjtP6IKdE3+VjI
	 gtyyj9acHsOUA4aBd8ncvtgqHmvI+7kyqpjDdFbvkosLUADJsKogobubpmL36T9R03vca
	 teCPNFKyRPcuRmh5Qt2lZK0K2S0OLu3NuDbX/RolAK7AOZ4vx4U6NCFf/9dmHZzEDPxNB
	 AB7Cj18ofZlmGRDtZ9y6AJ42SpozlY0PYELnSsorjtZ/2YYE/Jj6SYxelhd9fLd+Tag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0610606A335
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 00:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0610606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5804a635d4eso6979296b6e.2
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 16:47:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798505256; x=1799110056;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9U4O1d81o0NIHuWZAQ4+NCJBZS4v+jOFRaIfayQCleE=;
        b=r+kMP+3rBgwVvnoCVgcXEaSUWhd+RIGNc82/SczIaZ/U/fcHOECfxJWq/lhvphBItI
         bjjYKj3Ag705U4R7Oc6/nVw2RPeKrn8uXmhfvBdkbbwb2myyn9O7dGN8FTECeckS1hOu
         8L7Dv9MbfAIb+c5Ofxjfkqls1e9dv+5xv94CLoU/kLSoG3jnkHnH6ENZYJPGil3KRcqw
         ScSU2B/MAr5PhK++isNGlaIeG37OtoW4GYP1/+3BZ62V2ZcMaunC1OYXG8o6o188diSq
         2WLl8ItiYu3Kq5g6Z3nWXmoGUVNsR29kUQoryJoNKVxiskhS9oDzg/K6CaU/MaFg40N2
         pWGQ==
X-Forwarded-Encrypted: i=1; AL+hErE26bpUYNj1/VQEgKVBBLOl9JrMpUadbeJWC38U0sIy6fSFlvxO797/k2Ud3SSn6s2/N2cfsLxWIG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK7fpKWXfUD4frSCSpkjCp3ioUZof7EAqY32vy1v6OK7Fvm8re
	bPLOsukCIyWtvtOP0CW/d8ItfM7cutswzFcQ82RTZzFk5+XaWWIIjU1F/hP96/+wwVRkXjgC4bS
	Gg2/xULYkIeeGZnBv7T9X7XkPeGzC7cUNCXfvcPIc/+p2VF/6LK8PHZGts6A=
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2207:b0:572:5cdf:78d4 with SMTP id
 5614622812f47-589a55b1e47mr18214354b6e.66.1798505255875; Mon, 28 Dec 2026
 16:47:35 -0800 (PST)
Date: Mon, 28 Dec 2026 16:47:35 -0800
In-Reply-To: <20261221112449.1079529-1-xue01.he@samsung.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b330327.4c78ddbf.218105.0017.GAE@google.com>
Subject: [syzbot ci] Re: PCI/P2PDMA: Add interface for GPU DIO of sparse file
From: syzbot ci <syzbot+ci5f7430092597ba3b@syzkaller.appspotmail.com>
To: bhelgaas@google.com, brauner@kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-xfs@vger.kernel.org, logang@deltatee.com, xue01.he@samsung.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] PCI/P2PDMA: Add interface for GPU DIO of sparse file
https://lore.kernel.org/all/20261221112449.1079529-1-xue01.he@samsung.com
* [PATCH] PCI/P2PDMA: Add interface for GPU DIO of sparse file

and found the following issue:
BUG: Bad page state in refill_objects

Full report is available here:
https://ci.syzbot.org/series/9c2bb8e4-50e7-4f31-b60d-758880e2b801

***

BUG: Bad page state in refill_objects

tree:      vfs
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/vfs/vfs.git
base:      b309d33ec57dd598b952e8a80e55d0e1b279b856
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/a875fa7f-fc10-4109-b1d6-3a93d0f0f26e/config

BUG: Bad page state in process syz.2.55  pfn:1be661
page does not match folio
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xffffffffffffffff pfn:0x1be661
ksm flags: 0x57ff00000000000(node=1|zone=2|lastcpupid=0x7ff)
raw: 057ff00000000000 0000000000000000 00000000ffffffff ffffffffffffffff
raw: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000000
page dumped because: nonzero pincount
page_owner tracks the page as allocated
page last allocated via order 3, migratetype Unmovable, gfp_mask 0xd2820(GFP_ATOMIC|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 23, tgid 23 (ksoftirqd/1), ts 52449282230
 post_alloc_hook+0x1f9/0x250
 get_page_from_freelist+0x220f/0x2280
 __alloc_frozen_pages_noprof+0x1fe/0x410
 allocate_slab+0x7d/0x5e0
 refill_objects+0x2d5/0x350
 __pcs_replace_empty_main+0x2c8/0x6c0
 __kmalloc_noprof+0x476/0x710
 ieee802_11_parse_elems_full+0x14b/0x2a10
 ieee80211_inform_bss+0x1b3/0x1150
 cfg80211_inform_single_bss_data+0xd9c/0x1be0
 cfg80211_inform_bss_data+0x25b/0x3be0
 cfg80211_inform_bss_frame_data+0x51a/0xae0
 ieee80211_bss_info_update+0x772/0xa30
 ieee80211_scan_rx+0x552/0xa40
 ieee80211_rx_list+0x407b/0x4c10
 ieee80211_rx_napi+0x1ad/0x3d0
page last free pid 5682 tgid 5682 ts 52334786105 stack trace:
 __free_frozen_pages+0xc97/0xd90
 __slab_free+0x269/0x2c0
 qlist_free_all+0x99/0x100
 kasan_quarantine_reduce+0x148/0x160
 __kasan_slab_alloc+0x22/0x80
 kmem_cache_alloc_node_noprof+0x34f/0x600
 __alloc_skb+0x1db/0x7a0
 mld_newpack+0x165/0xcb0
 add_grec+0x119f/0x19d0
 mld_send_initial_cr+0x288/0x550
 ipv6_mc_dad_complete+0x87/0x410
 addrconf_dad_completed+0x8af/0xe60
 addrconf_dad_work+0xcf8/0x15c0
 process_scheduled_works+0xc3d/0x1630
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
Modules linked in:
CPU: 1 UID: 0 PID: 6163 Comm: syz.2.55 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 bad_page+0xdc/0x120
 free_tail_page_prepare+0x25b/0x3e0
 __free_frozen_pages+0x930/0xd90
 __slab_free+0x269/0x2c0
 qlist_free_all+0x99/0x100
 kasan_quarantine_reduce+0x148/0x160
 __kasan_slab_alloc+0x22/0x80
 __kmalloc_noprof+0x302/0x710
 copy_splice_read+0x16f/0xaa0
 splice_direct_to_actor+0x4b6/0xcb0
 do_splice_direct+0x195/0x290
 do_sendfile+0x52e/0x7c0
 __se_sys_sendfile64+0x144/0x1a0
 do_syscall_64+0x166/0x520
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fa2b4fa9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fa2b5e74028 EFLAGS: 00000246 ORIG_RAX: 0000000000000028
RAX: ffffffffffffffda RBX: 00007fa2b5235fa0 RCX: 00007fa2b4fa9c99
RDX: 0000000000000000 RSI: 0000000000000003 RDI: 0000000000000003
RBP: 00007fa2b503b203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000080000001 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fa2b5236038 R14: 00007fa2b5235fa0 R15: 00007fff4998fbe8
 </TASK>
BUG: Bad page state in process syz.2.55  pfn:1be660
page: refcount:-1 mapcount:0 mapping:0000000000000000 index:0xffff8881be665000 pfn:0x1be660
head: order:0 mapcount:0 entire_mapcount:1 nr_pages_mapped:0 pincount:0
flags: 0x57ff00000000040(head|node=1|zone=2|lastcpupid=0x7ff)
raw: 057ff00000000040 ffff888100041dc0 dead000000000100 0000000000000000
raw: ffff8881be665000 0000000000100000 ffffffffffffffff 0000000000000000
head: 057ff00000000040 ffff888100041dc0 dead000000000100 0000000000000000
head: ffff8881be665000 0000000000100000 ffffffffffffffff 0000000000000000
head: 057ff00000000000 0000000000000000 00000000ffffffff 0000000000000000
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000000
page dumped because: nonzero _refcount
page_owner tracks the page as allocated
page last allocated via order 3, migratetype Unmovable, gfp_mask 0xd2820(GFP_ATOMIC|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 23, tgid 23 (ksoftirqd/1), ts 52449282230
 post_alloc_hook+0x1f9/0x250
 get_page_from_freelist+0x220f/0x2280
 __alloc_frozen_pages_noprof+0x1fe/0x410
 allocate_slab+0x7d/0x5e0
 refill_objects+0x2d5/0x350
 __pcs_replace_empty_main+0x2c8/0x6c0
 __kmalloc_noprof+0x476/0x710
 ieee802_11_parse_elems_full+0x14b/0x2a10
 ieee80211_inform_bss+0x1b3/0x1150
 cfg80211_inform_single_bss_data+0xd9c/0x1be0
 cfg80211_inform_bss_data+0x25b/0x3be0
 cfg80211_inform_bss_frame_data+0x51a/0xae0
 ieee80211_bss_info_update+0x772/0xa30
 ieee80211_scan_rx+0x552/0xa40
 ieee80211_rx_list+0x407b/0x4c10
 ieee80211_rx_napi+0x1ad/0x3d0
page last free pid 5682 tgid 5682 ts 52334786105 stack trace:
 __free_frozen_pages+0xc97/0xd90
 __slab_free+0x269/0x2c0
 qlist_free_all+0x99/0x100
 kasan_quarantine_reduce+0x148/0x160
 __kasan_slab_alloc+0x22/0x80
 kmem_cache_alloc_node_noprof+0x34f/0x600
 __alloc_skb+0x1db/0x7a0
 mld_newpack+0x165/0xcb0
 add_grec+0x119f/0x19d0
 mld_send_initial_cr+0x288/0x550
 ipv6_mc_dad_complete+0x87/0x410
 addrconf_dad_completed+0x8af/0xe60
 addrconf_dad_work+0xcf8/0x15c0
 process_scheduled_works+0xc3d/0x1630
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
Modules linked in:
CPU: 1 UID: 0 PID: 6163 Comm: syz.2.55 Tainted: G    B               syzkaller #0 PREEMPT(full) 
Tainted: [B]=BAD_PAGE
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 bad_page+0xdc/0x120
 __free_frozen_pages+0xd3b/0xd90
 __slab_free+0x269/0x2c0
 qlist_free_all+0x99/0x100
 kasan_quarantine_reduce+0x148/0x160
 __kasan_slab_alloc+0x22/0x80
 __kmalloc_noprof+0x302/0x710
 copy_splice_read+0x16f/0xaa0
 splice_direct_to_actor+0x4b6/0xcb0
 do_splice_direct+0x195/0x290
 do_sendfile+0x52e/0x7c0
 __se_sys_sendfile64+0x144/0x1a0
 do_syscall_64+0x166/0x520
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fa2b4fa9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fa2b5e74028 EFLAGS: 00000246 ORIG_RAX: 0000000000000028
RAX: ffffffffffffffda RBX: 00007fa2b5235fa0 RCX: 00007fa2b4fa9c99
RDX: 0000000000000000 RSI: 0000000000000003 RDI: 0000000000000003
RBP: 00007fa2b503b203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000080000001 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fa2b5236038 R14: 00007fa2b5235fa0 R15: 00007fff4998fbe8
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
