Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371672;
	b=IqwW2pNgxRGGyerdsAptnWHIs8jX0iba9J+7TYJMN9SF6hhP+R0pWEBQjooQWQzd/upC
	 jyjqPnu8qwqRDXwNSbKUbkFgKrOQlbuR8AVf4oOLzwQfI8Iv6p9G2YaIU9NvIqHhfQbNl
	 XiiveguLRybisUPc0TvSX9mY0VLPz/KKir0EZKIUdXY55dXPCpsxZTZSrFwiWSiITmYSJ
	 aUkp6yj4c6itOWuuK5N3tIGrBDTknAT0tXKC9tOYXWoxYlSItoMqsBiXx92Z3JsVdOh/D
	 YpEx3+zjjnGq/TUXeEXACqKCoW916LfDjUWAUv2UfQrfOMlg+rK/Qdq1qgYTcX3BPWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Jat+yunzsIvOiVIHWO3uFbMy/qWOKzQOj6g8cJbBNIY=;
	b=Qf8NxR1wJGfvIqaoMiYcM/FqndtWzxH6OqlgG8y/b4krCjP5SYldexTfyV3LDD4F5/MO
	 ZI0KaIrop0zgXCbwaAdcakrCMXZrAmf+spTyWA7LuijCrhKQOkT0qagleSknmMXfRX3CC
	 LE8C/l9D0pokpvCRWfynztoKZEI0ySQb0kiDyli3ZQ9RQ6LGDkL1oFLoGtnCeuOKK1QkP
	 mOMl4Tu7eOxuSwrLGK7yxkQ6O7w23nqoWcNwZEjM3VnVMzyT7/abiZbojP0ZSOW/u1o+k
	 Srk/Sa3oS23EY67MKIoSvlrGT+wLqXhlDvKhx3tNvbS9MKFIHFHxZCtX3R/2HpWxaSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TJ4lX9Ui;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAB8606B553
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 21:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACAB8606B553
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TJ4lX9Ui
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4a72bcd6599so1090267fac.0
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 13:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371671; x=1797976471; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jat+yunzsIvOiVIHWO3uFbMy/qWOKzQOj6g8cJbBNIY=;
        b=TJ4lX9Uivd2DSfQYGWDRPEnUGhPfgpcEKaSS+9QB8IOfLSpRMYmsA53VUMNpsi4nfb
         jbGvU8F+RtSYk6UpNgTKNFyfoWz2BDjqUWI57OVwMzzOimMC75hUjDVye7RcV674oq6N
         Fe5yTPGFW9VdYcatO3/7ENRLv2571B9AcgnR3DHvFRaaJwXG2tAAlYivOGFQWgdAVq7u
         /Mg117DJksT3LiSlF/yP9zn43m58wPESRSmk7hb83SEybqZXGDPyuL7C0ZUxVCYJRDP2
         wiOvayahONpd/Opjig6qNuUh4d1JuM6OsbT651bw8lErTnaTuw9tjHcInIaw4C0O27jh
         Kw3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371671; x=1797976471;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jat+yunzsIvOiVIHWO3uFbMy/qWOKzQOj6g8cJbBNIY=;
        b=P4LUMK32/vuKw8vKZNCfrrZLhcZzwQBJC4YprcKcAO5J5fR6pddCQg/YWICJDgbDKm
         2micEFk9lnQqnZtsaL18ZQzABBmLSIPW8wcrVo8u3KydHP3xYba1lSOETTpLbMluN0Rp
         PhgC/xqYmxJ88uMnw/zVm0Xdu2qwN/V+zq9Ubo4PqNBgSb5vAH3Ho6PJ1fnPzAY77Zh5
         q7e5mClGpfL+EiygGpLqPOaD3KL4M+mfKiFZPs6V45J+FZGoKh/YHTS1tEfpcjouk9aB
         hn0C4Srp+poTzW8sg99G8HGeaNFyWb6kiXr+rbDIkiKumSVwxTZIIm5XuXASklNlXANk
         YPhQ==
X-Forwarded-Encrypted: i=1; AL+hErGVHd9T55jPvcnMpWKV+BaEpT4HKcp4rQeEzdk5hMTqshSd8t6NhcnlByaM8K69t0fAwneFM2+PpLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw/b4FwdNAZOb/or100WaA7WbG3a5YeJ/m+FZtWBf0AFL/OUed
	/wm4EnMS37is00m2ThSz4W8Koe7gOzrB+IRdoYkl78Z5y8JnUnpaSP0st1e1HGykTxIlbJ2cjt8
	bMZc2jT+166Z78g==
X-Received: from ioo22-n1.prod.google.com ([2002:a05:6602:8656:10b0:9ca:dc6e:2262])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3386:20b0:71b:817f:63cd with SMTP id 006d021491bc7-71ff1f2dde1mr63854eaf.56.1797371670467;
 Tue, 15 Dec 2026 13:54:30 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:05 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-20-dmatlack@google.com>
Subject: [PATCH v3 19/20] PCI: Remove the per-capability save buffers
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Delete struct pci_cap_saved_state, struct pci_cap_saved_data,
pci_dev.saved_cap_space and the helpers that managed them. Every capability
now saves its registers in the offset-indexed saved config store, so
nothing is left to find, allocate or free.

Drop pci_free_cap_save_buffers() from pci_release_capabilities();
pci_saved_config_release() already frees what the store allocated.

pci_store_saved_state() and pci_load_saved_state() no longer have to append
and consume the records of the capabilities that still had a buffer, so the
blob they exchange is now just the saved DWORDs.

struct pci_dev shrinks by 8 bytes on x86_64 (2504 to 2496).

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c   | 131 --------------------------------------------
 drivers/pci/pci.h   |  19 -------
 drivers/pci/probe.c |   1 -
 include/linux/pci.h |   1 -
 4 files changed, 152 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 5569aec9bd32..d42c232e4ab1 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1848,28 +1848,6 @@ static const u16 pcie_saved_regs[] = {
 	PCI_EXP_SLTCTL2,
 };
 
-static struct pci_cap_saved_state *_pci_find_saved_cap(struct pci_dev *pci_dev,
-						       u16 cap, bool extended)
-{
-	struct pci_cap_saved_state *tmp;
-
-	hlist_for_each_entry(tmp, &pci_dev->saved_cap_space, next) {
-		if (tmp->cap.cap_extended == extended && tmp->cap.cap_nr == cap)
-			return tmp;
-	}
-	return NULL;
-}
-
-struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap)
-{
-	return _pci_find_saved_cap(dev, cap, false);
-}
-
-struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev, u16 cap)
-{
-	return _pci_find_saved_cap(dev, cap, true);
-}
-
 static void pci_reserve_pcie_state(struct pci_dev *dev)
 {
 	unsigned int i;
@@ -2074,32 +2052,12 @@ EXPORT_SYMBOL(pci_restore_state);
  * @dword_map: one bit per DWORD of configuration space, set if that DWORD
  *	       was saved
  * @dword_val: saved values, in ascending configuration space offset order
- *
- * Capabilities that have not moved to the saved config store yet keep their
- * own buffer, and their records trail @dword_val until the last of those
- * buffers goes away. Both areas vary in length and only one of them can be a
- * flexible array member, so the records are reached with
- * pci_saved_state_records() rather than declared here.
  */
 struct pci_saved_state {
 	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
 	u32		dword_val[];
-	/* struct pci_cap_saved_data cap[] follows dword_val */
 };
 
-/*
- * The records that follow the saved DWORDs, one per capability that still has
- * its own save buffer, terminated by an empty record.
- */
-static struct pci_cap_saved_data *
-pci_saved_state_records(struct pci_saved_state *state)
-{
-	unsigned int nr_dwords = bitmap_weight(state->dword_map,
-					       PCI_CFG_SPACE_EXP_DWORDS);
-
-	return (struct pci_cap_saved_data *)&state->dword_val[nr_dwords];
-}
-
 /**
  * pci_store_saved_state - Allocate and return an opaque struct containing
  *			   the device saved state.
@@ -2110,8 +2068,6 @@ pci_saved_state_records(struct pci_saved_state *state)
 struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 {
 	DECLARE_BITMAP(map, PCI_CFG_SPACE_EXP_DWORDS);
-	struct pci_cap_saved_state *tmp;
-	struct pci_cap_saved_data *cap;
 	struct pci_saved_state *state;
 	unsigned int dword, i = 0;
 	size_t size;
@@ -2128,11 +2084,6 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	size = struct_size(state, dword_val,
 			   bitmap_weight(map, PCI_CFG_SPACE_EXP_DWORDS));
 
-	/* Room for the buffers that are left, and for the terminator */
-	size += sizeof(struct pci_cap_saved_data);
-	hlist_for_each_entry(tmp, &dev->saved_cap_space, next)
-		size += sizeof(struct pci_cap_saved_data) + tmp->cap.size;
-
 	state = kzalloc(size, GFP_KERNEL);
 	if (!state)
 		return NULL;
@@ -2145,15 +2096,6 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 		state->dword_val[i++] = pci_saved_config_get_dword(dev, off);
 	}
 
-	cap = pci_saved_state_records(state);
-	hlist_for_each_entry(tmp, &dev->saved_cap_space, next) {
-		size_t len = sizeof(struct pci_cap_saved_data) + tmp->cap.size;
-
-		memcpy(cap, &tmp->cap, len);
-		cap = (struct pci_cap_saved_data *)((u8 *)cap + len);
-	}
-	/* Empty record terminates the list */
-
 	return state;
 }
 EXPORT_SYMBOL_GPL(pci_store_saved_state);
@@ -2166,7 +2108,6 @@ EXPORT_SYMBOL_GPL(pci_store_saved_state);
 int pci_load_saved_state(struct pci_dev *dev,
 			 struct pci_saved_state *state)
 {
-	struct pci_cap_saved_data *cap;
 	unsigned int dword, i = 0;
 
 	dev->state_saved = false;
@@ -2187,19 +2128,6 @@ int pci_load_saved_state(struct pci_dev *dev,
 		pci_saved_config_set_dword(dev, off, state->dword_val[i++]);
 	}
 
-	cap = pci_saved_state_records(state);
-	while (cap->size) {
-		struct pci_cap_saved_state *tmp;
-
-		tmp = _pci_find_saved_cap(dev, cap->cap_nr, cap->cap_extended);
-		if (!tmp || tmp->cap.size != cap->size)
-			return -EINVAL;
-
-		memcpy(tmp->cap.data, cap->data, tmp->cap.size);
-		cap = (struct pci_cap_saved_data *)((u8 *)cap +
-		       sizeof(struct pci_cap_saved_data) + cap->size);
-	}
-
 	dev->state_saved = true;
 	return 0;
 }
@@ -3707,56 +3635,6 @@ void pci_ea_init(struct pci_dev *dev)
 		offset = pci_ea_read(dev, offset);
 }
 
-static void pci_add_saved_cap(struct pci_dev *pci_dev,
-	struct pci_cap_saved_state *new_cap)
-{
-	hlist_add_head(&new_cap->next, &pci_dev->saved_cap_space);
-}
-
-/**
- * _pci_add_cap_save_buffer - allocate buffer for saving given
- *			      capability registers
- * @dev: the PCI device
- * @cap: the capability to allocate the buffer for
- * @extended: Standard or Extended capability ID
- * @size: requested size of the buffer
- */
-static int _pci_add_cap_save_buffer(struct pci_dev *dev, u16 cap,
-				    bool extended, unsigned int size)
-{
-	int pos;
-	struct pci_cap_saved_state *save_state;
-
-	if (extended)
-		pos = pci_find_ext_capability(dev, cap);
-	else
-		pos = pci_find_capability(dev, cap);
-
-	if (!pos)
-		return 0;
-
-	save_state = kzalloc(sizeof(*save_state) + size, GFP_KERNEL);
-	if (!save_state)
-		return -ENOMEM;
-
-	save_state->cap.cap_nr = cap;
-	save_state->cap.cap_extended = extended;
-	save_state->cap.size = size;
-	pci_add_saved_cap(dev, save_state);
-
-	return 0;
-}
-
-int pci_add_cap_save_buffer(struct pci_dev *dev, char cap, unsigned int size)
-{
-	return _pci_add_cap_save_buffer(dev, cap, false, size);
-}
-
-int pci_add_ext_cap_save_buffer(struct pci_dev *dev, u16 cap, unsigned int size)
-{
-	return _pci_add_cap_save_buffer(dev, cap, true, size);
-}
-
 /**
  * pci_reserve_cap_state - reserve room to save capability registers
  * @dev: the PCI device
@@ -3771,15 +3649,6 @@ void pci_reserve_cap_state(struct pci_dev *dev)
 	pci_reserve_vc_state(dev);
 }
 
-void pci_free_cap_save_buffers(struct pci_dev *dev)
-{
-	struct pci_cap_saved_state *tmp;
-	struct hlist_node *n;
-
-	hlist_for_each_entry_safe(tmp, n, &dev->saved_cap_space, next)
-		kfree(tmp);
-}
-
 /**
  * pci_configure_ari - enable or disable ARI forwarding
  * @dev: the PCI device
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 3f60f00b538d..9d530f2c4645 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -247,26 +247,7 @@ int pci_bridge_secondary_bus_reset(struct pci_dev *dev);
 int pci_bus_error_reset(struct pci_dev *dev);
 int pci_try_reset_bridge(struct pci_dev *bridge);
 
-struct pci_cap_saved_data {
-	u16		cap_nr;
-	bool		cap_extended;
-	unsigned int	size;
-	u32		data[];
-};
-
-struct pci_cap_saved_state {
-	struct hlist_node		next;
-	struct pci_cap_saved_data	cap;
-};
-
 void pci_reserve_cap_state(struct pci_dev *dev);
-void pci_free_cap_save_buffers(struct pci_dev *dev);
-int pci_add_cap_save_buffer(struct pci_dev *dev, char cap, unsigned int size);
-int pci_add_ext_cap_save_buffer(struct pci_dev *dev,
-				u16 cap, unsigned int size);
-struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
-struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
-						   u16 cap);
 
 /* DWORDs of the configuration space header, i.e. pci_saved_config.header[] */
 #define PCI_STD_HEADER_DWORDS	(PCI_STD_HEADER_SIZEOF / sizeof(u32))
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 0ea5242fc6c6..0c5f3023b325 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2483,7 +2483,6 @@ static void pci_release_capabilities(struct pci_dev *dev)
 	pci_aer_exit(dev);
 	pci_rcec_exit(dev);
 	pci_iov_release(dev);
-	pci_free_cap_save_buffers(dev);
 	pci_saved_config_release(dev);
 }
 
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 7981118a6474..cf0188fda782 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -558,7 +558,6 @@ struct pci_dev {
 
 	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors */
 	struct pci_saved_config saved_config; /* Saved config space */
-	struct hlist_head saved_cap_space;
 
 #ifdef CONFIG_HOTPLUG_PCI_PCIE
 	unsigned int	broken_cmd_compl:1;	/* No compl for some cmds */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

