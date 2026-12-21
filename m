Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891340;
	b=QNnu39Kp2CgzJqNS062aDykkGLlD2ubCTF5tGiB2FbhPrTCXVr83iFHHSgZ+dNUN/5uf
	 Nm4KNmLFGUHBmT3ua5bFzg5/Qwyie1zq+iMYmm9KxM5g2Zd2HwZfonyKbDIaJdv2HfFL6
	 R3Zq5l/bugVHveoqW4e1BPPEwA/9XvFfhu07rfNaxC8s04dULFO+ZmedQ5XzgTGHllA5G
	 Zu/uDh6LXQwoSer9MVKz0+K0T6sc8dHfE8O0xxplsL+gFlrj7dhBnniauHC6seCcfaULv
	 h7GeDlAUsHlfLTaCZR2NOwyl2SIWW0N+Y/uhZvDqWHneP5MfPBqGqfK+JeUlVp0w25g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zyYGwLwMtTs9+FcBGWU89qXN7e0Kik5Hv/fATYjMFHw=;
	b=psPf1RvCo02bYKHcgmhgetHjLyTJt9fJorxsfpDUEU+i7rbkb+ND/coCOwoTDbfJkXeg
	 cQDtgOGCxXYRgrmhsoi9LgTQX/pt2pp/QYyckOjCJ3ckl6zfb52w6SqPZdnuffhj5/Cok
	 upEWpHwmMTValYFYNGQ7nidTntwSEcw5Qwg1he35tm55QTqcyoqecVI3nVCi7gN+uzsGN
	 IAU57qDdc5febxa5YFWVN0Mtg2Y5XPM4kw0zcfY7fTcj1xHmOqu+gIjCiUCiZxWkfgq1A
	 v1TfDEblBcdwWzBVvrJ0QFi+xsfVWvku/kIFspw8CX0gMNZuESmsoiEcYJEhAs9K+Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qm8N1Ruq;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8D0606A330
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 22:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8D0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qm8N1Ruq
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-7324cbf4783so161026eaf.2
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 14:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891338; x=1798496138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zyYGwLwMtTs9+FcBGWU89qXN7e0Kik5Hv/fATYjMFHw=;
        b=qm8N1Ruq38zFa/7F+ku2n6nESnUAMYRJaHFzbCbcjKTRRRD2LYfATW6ZXlPDdOMdWa
         M9X9cQNnUk8jNUm5/34s5sXeDZwX3ndVABTRtKdxC+K6FhlrVWoQHBBb9SELpAkwSjmM
         iFKGWfdbKWXg30F0Uog/7eIQqdhXAeczGN7xKjsmfWDE8yIYq9SnvhUvaqlVwdMG2f5W
         fow8yfoqmOnBR0p3R95vFXNhd2P/21rAbs8RHbNuE/UmGbC96pf2lZ14hH0fXW1efkX1
         Te9NplfGr9vYxhTdJhyZMMo3yIFvpmqTQwc1nSQBl547694eCi0Ywvz58nOK73O8E2p/
         gPBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891338; x=1798496138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyYGwLwMtTs9+FcBGWU89qXN7e0Kik5Hv/fATYjMFHw=;
        b=1EARAN+/AboKMjHvNofZMI6kSw0gdtHmtHCdzqPLkV5K/okKo+29jTTs6dvdl+DJ6/
         UGinKQdOavH0cp+4rpYN518yvSFmy5dWX2SQebo5SJ/6urs65tYV19j2lQ4y3B5CBdri
         F41rQNO3Xfmy5hb8VyGMKxfEvKkCiPpjI2mFUn9mNj0JPoysDZnx3zdOXHNKPkEVrB3L
         HLIMBKPFdEmeRYbXB9UvEhz1akmIJ6b782Vu2JXklramsIM2uBbqk/4p05cyOllUsarh
         TCmgk0SHj6bQTCwdpX7wmU3fhGMcIO6ErgIlF105R3g5qlGwXm9EAjocrnj7UDQazHLo
         ezwg==
X-Forwarded-Encrypted: i=1; AL+hErG31M9O5fu89pNwHRckPCDox5TT7yVlIYDsprqVd9w5NbvmZokxkv8seE1MnceCm3eCRc4GzubtAkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZUflMQscj5nFLzppbMhUEYFYzqeJuRrQ05FtENNrQVaIbifB6
	uOEKot7xjM1UrjHzXV1CFJZD0TyJFBe/QZoHJRBjkY3rP7+Uvl5dOBDS
X-Gm-Gg: AZFdTZdx3OTTvC37ecMTVoNFT8EZx2ueEsrTb0TiR4bjBQMgDS/GRdwbe1KX/EommMh
	2X4t64hLdhr5XpSCWRw467pZswP/x1nNNFQHrPPROrcMvjBAWccPWpCzQp997jXePulSFKTzHc4
	9OkGtWzPfSaGx2rAmNCSgc+SDn3BVYpw2x3UWVleSv4PlUak1FKgSBYwVurygwezXZSEz/d4xCP
	55tL0bawzuHW9OEVe/LD9HV3FEc2eLwsuT6tM0CcfE2oPu5IEuj8pq++BWIU3VTluN4KPrBkJWz
	VuZ5Ji/ej6me1OcPSp9PEdJUUnDZoUR2a4RhUzjdFzTq43PUH5VoY+K3d+7zgKxUPQ2gsuKovGG
	9m0v7dU35UkdV8VVPDWbrNT9qdr0yMqvck2nBbNHl+SXOiky/9XVFv97HEzsHkDPO+t1lxKKiff
	gqxySKulCNMM3bo4AjctKe9pFZOFxn6ms+wsHQQ6dkOkEO/M0bQSQV2QCguhcN6ZY4Y0+XvRm0x
	f6RfJi1ptCxTHPqV8QNPt/ngYh79SQiG+c9IMAnXTervUX91PzKnkwztJp7eQODh/eibhaefXLz
	HIoKoj1okyjrpjfNxTkOpEvu2afDqR831FivlpiiNtFvuoHDSvbHeHlLJ7Gz1aW799styad6vW+
	Y0Ze1YByvxrQ+h4xh8hsF9RdMbnDqR+sWbfStzt9Da7qJPdA3yQGjylGwG5g=
X-Received: by 2002:a05:6820:c8d:b0:725:ffb1:facf with SMTP id 006d021491bc7-73ac93ba91dmr64830eaf.90.1797891338294;
        Mon, 21 Dec 2026 14:15:38 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6a4bff4esm6161629eaf.10.2026.12.21.14.15.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 14:15:37 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] PCI: Keep the size found in a bridge memory window as optional size
Date: Mon, 21 Dec 2026 14:15:34 -0800
Message-Id: <20261221221534.54405-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Until commit f909e3ee3ed1 ("PCI: Remove old_size limit from bridge window
sizing"), pbus_size_mem() did not size an unassigned bridge window
smaller than the size its resource had. Now a bridge with nothing behind
it loses its memory windows when they are sized again, for example after
the bridge was removed and rescanned: they are disabled as unused.

Such a bridge can have hotplug slots. For a conventional PCI bridge that
was found at boot or by a rescan and whose slots are handled by acpiphp,
is_hotplug_bridge is not set and no reserve is added, so the windows that
firmware had set up were the only room for a card added later. That card
now gets no memory:

  pci 0000:04:01.0: BAR 0 [mem size 0x00020000]: can't assign; no space
  pci 0000:04:01.0: BAR 0 [mem size 0x00020000]: failed to assign
  e1000 0000:04:01.0: probe with driver e1000 failed with error -5

Request the size found in the window as its optional size, which is
given up when it does not fit. Do this only for a window that still holds
the range read from the bridge. A window that was released, as in the BAR
resize that the commit fixed, or that could not be claimed or assigned
starts at 0 or has IORESOURCE_UNSET, and a window that was sized as
unused before has IORESOURCE_DISABLED. A bridge that gets a hotplug
reserve asks for that reserve only, as before.

Fixes: f909e3ee3ed1 ("PCI: Remove old_size limit from bridge window sizing")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
Tested in QEMU (x86-64, i440fx and q35, SeaBIOS) on pci/next: eight
topologies, six "pci=" settings, 22 steps each (rescan, remove and
rescan of devices and of bridges, SR-IOV, hot-add through acpiphp and
pciehp, resource_alignment); every device, resource and driver
compared with the unpatched kernel after each step. Without the patch
the card added below the rescanned bridge fails as above; with it the
card works, as on 6.1 and on the parent of f909e3ee3ed1. With
pci=hpmemsize=0,hpiosize=0 the unpatched kernel fails the same way for
PCIe root ports whose slots acpiphp handles (QEMU q35), and the patch
fixes that too.

One step is worse with the patch: a 512 MiB BAR found by a later
rescan below that bridge is not assigned, because the kept window is
not sized again. The parent of f909e3ee3ed1 and 6.1 do the same, and
so does the unpatched kernel when the bridge was never removed.

The old size is part of the window's one optional request: when it
does not fit, the optional sizes of the devices below (ROM, VF BARs)
are not added either, as with a hotplug reserve. Before the commit the
old size was required.

Not changed: a bridge with a hotplug reserve gets only that reserve
after a rescan, also where firmware had given it more (QEMU
pcie-root-port pref64-reserve=).

Not tested: a BAR resize (no such device in QEMU 7.2) and other
architectures. By reading: where pci_read_bridge_bases() is not called
(arm64, riscv), the window resource starts at 0 and the patch does
nothing.

Found with the help of an AI coding assistant.

 drivers/pci/setup-bus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index e9b6fe8ee52d..9ce277dc8ab7 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -1304,6 +1304,10 @@ static void pbus_size_mem(struct pci_bus *bus, struct resource *b_res,
 	if (resource_assigned(b_res))
 		return;
 
+	if (realloc_head && !add_size && b_res->start &&
+	    !(b_res->flags & (IORESOURCE_UNSET | IORESOURCE_DISABLED)))
+		add_size = resource_size(b_res);
+
 	max_order = 0;
 	size = 0;
 

base-commit: 42afe1f0e3020f9235be74e308c649a25470ac51
-- 
2.39.3 (Apple Git-146)

