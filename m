Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611587;
	b=aq6xX/FSs54j5LrcJaAqcSqm/ej3MRUP6YKmOfeafh9+QQztEjZD71SlSUdDebqkOXkV
	 RwkRUaLTnaWAHIQNY4+2cBnFrA/u55kLvRjyaP7XPsF5jwtOPoj7YT438wl6kVnIB8okH
	 lsw1VnqX5ls8FRmanuhMyOzNIiCMY5Y3gQOWp13a+Gl7dczCt+7gxRRo75vg8ygww9qs2
	 +QExzVtLghGBRAvWlLo+fLv9LQU2G9iNgF03id2McqNJHKlff8JD+oXdncp6odqUy/ad1
	 T7P8VIGhcNlu7nG2JM9zjxAJpuImMHsZzBv+VhFeCy2/4N2BXxYh3EyxzRd6Ud0zqLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Wrp2IdyXxn0LJIDdZVk9NWFtG+KtU0M3QlZayNfwqyY=;
	b=N200VIjCia/ej/m1Oj0Drt7F0PSy6V/MOl/DC2HxjLKOsUJHLLXDpQWOiZx2l8fVPs6N
	 KIS89Tjtam8FrGPYik8E5RXInh2L7hzGUGbU89wQEmO1ntz97EkIiqprU1qew6bP0upnE
	 0k1tVz5rJ7Rkof8QzJHY3gFb1DPtGW6YKKc0Yo6Ka4no8M8YpRnkrjONYBh2AewBtj5DD
	 SVQhlSpWQCZzX46mo9UYsBEQfufPnD9E6V65BOymOFhB+RsdsvjkNnViv3I4BiyBihtoz
	 MYT+BTV4MiEfeAF3Q+8dJzvDAWf+5NhyjutlmxC4AhSHihUczJYerVDzt4wMxpyJ+Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NPlnP/Oa";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473E3606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 06:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 473E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPlnP/Oa
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso3187986a91.2
        for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 22:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798611586; x=1799216386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wrp2IdyXxn0LJIDdZVk9NWFtG+KtU0M3QlZayNfwqyY=;
        b=NPlnP/OayuI9FoujC2Ni7ezxYCSSRM9uaDJsOBr21A2BGbYLuAkNhruNR+++fY/kJh
         3tZfEPgVKiXvFzrQb+0CRAYB+TxhZhafZ+kp+c3blb48HQbIjwxsX9O9G6+pQFIcSEjX
         aGUX+NiEOozOxS4Wsh77cY3/u/jqUAEsU/d9fyfbGjT6QkI9EyG/pHaxbRuZoPTqM40u
         PhpvI/sEMZEpwNbP3v0Uek+OpdebEQU4AgJvlojbmmcZVicv0YEU6xyH+ypDbAbD9IlG
         opwBqWFu9kLRScVZj1yZJsTlsGcczpLxqKQdC1myQgKtN3iCLeJFE6UJgWGKIPayIiB3
         AI2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611586; x=1799216386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wrp2IdyXxn0LJIDdZVk9NWFtG+KtU0M3QlZayNfwqyY=;
        b=yzySgsodO6ONRdm7vSazhRHu3zLfHyDOTJXRP32pSx/Qig9yOzch6NnP6tKEhVc0U6
         DCxZ6SoZ/QC1fKsQzDsjSSQL32txaghCcL7w/Gtzwm/ac3gEhetYK/d7yUTSSilsl7zm
         oioeaYI3WIYBblKVRM0QBnZmgYNwEv3/I5wUcF8KyoO2d9l0pOEGxz/wroK1RG3pccPS
         IZNb+C7G2m4z3LmJQNRlL8vgqUQs2cpgts9MCRfDpORg2jLcL2yUBoUA1eftZFZHUZMv
         9mOOyChZHyFdnGx+JYdrAmdsNnfHxgJtey9zjLpGrC3EggoB9Qr/M7lQGLV8XSJEc4i9
         KUnA==
X-Gm-Message-State: AB4q+uFFSJcZmxa2HfqKm90VlZ+OE0oNFCxpX7u8kd41bK3eanRbaQbj
	BC0o1rV3/hrS7cUYqcffpOJH8yzEsyoE8etpRT3U4O0w9yaLfwlP9r2o
X-Gm-Gg: AZFdTZfcZL2wrE33Qv8LhD2HsfDalUHXKbZT/A7Ri0W214kLF9h1Ip4PRle9h1TdZXk
	GA6h3yubnqITkkV1j2su8MNHIGg2QyZDBaAgybZbH1jt0x0z2OC/RrbX13PX9XiJENqE+1OuML/
	qunaaIetpiPUcZ6gTs2oxMmbPe8jt+riqeDzzXUlWHq3BexZnc4OS+x2IP+8IvmIFQjXE7wp7SY
	1W1brxtNz/PZfJ3QqnoENDR9431RJXLTN4H+PLaaihkNvUJmQ0e0pqlJA9TgXLdMBGeNIEiy/aT
	SG380Pe4gz3dQmJ5AKu0wR9ZakzM4mDveedeD1WMa0uvvepM5Msi3ClPb2RF3QBprK4BqyTbPci
	RNLZNgMATx4c9seZR2dhVnO9+vF75F/QOw4L3be9P/B63plCtlqzi34lK7QgRmdZOJpndA35lPp
	7vwK+2qDRBtjc39H0wwmKois2/whJs7YGdMQmUGX/Z+0d3vtJE9aO5xtpQ/jZWyUr0ogULWpiuZ
	R5Vw0aWTdcVwC8XhipeU5XKrHPw45YlmtK46b3r8Q+EVDDao3h2T0n9yUqOmSDAXXsBozriVm+S
	kPbyVBJoVB6AuNFit/IWTIJNB69TSr5zp+4wZ4HImhTyZu2PcmFqt8XSIfzfKsULUciFrIYdUW+
	wENJeiXJ9uB7ZltWU7WmXH7JVTwTW8CZYJfg6OPqRlwGV0IGpaBGupg3gg6efM5cyLxuCj36mTl
	wy9fXPFtuD2XUOeJhjnIAjKm/GpWwY4DIy2jkST21RFpfa6XF7yky18I/2eWw=
X-Received: by 2002:a17:90a:e705:b0:3a5:c08:4c41 with SMTP id 98e67ed59e1d1-3bbbb6be02dmr17141097a91.50.1798611586416;
        Tue, 29 Dec 2026 22:19:46 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm20046068a91.4.2026.12.29.22.19.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:19:45 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Vidya Sagar <vidyas@nvidia.com>,
	"David E. Box" <david.e.box@linux.intel.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Cc: linux-pci@vger.kernel.org,
	tianyaxiong@kylinos.cn,
	rathodpriyank@google.com
Subject: [PATCH 0/3] PCI/ASPM: fix the saved state when the configuration changes
Date: Tue, 29 Dec 2026 22:19:24 -0800
Message-ID: <20261230061927.1659072-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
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

When the ASPM configuration changes, the ASPM core also updates the saved
state of the devices on the link. It does that by reading the registers
back, which goes wrong if a device is in D3cold at that time. On a laptop
with a discrete GPU, changing the ASPM policy while the GPU is powered off
can leave the GPU unusable until a reboot.

Patch 1 fixes that failure. The saved Link Control register of the Root
Port picked up Link Disable, which the platform firmware sets while the
GPU is off, so resume disabled the link again.

Patch 2 fixes the same kind of problem for the L1SS registers, where all
ones are saved for a device in D3cold.

Patch 3 updates the saved state of all functions of a device instead of
function 0 only.

Patches 1 and 3 overlap with patches 1 and 2 of this series by Yaxiong
Tian, which I found only after writing mine:

  https://lore.kernel.org/linux-pci/20261130014347.164678-1-tianyaxiong@kylinos.cn/

That series still reads Link Control back, and skips the update if the
read fails. As Priyank Rathod noted in the review, a policy change in
D3cold is then lost on resume, and the L1SS registers are not covered.
This series saves the values that were written, so it needs no read.
Patches 3 and 4 of that series fix other bugs and are not affected.

The same review pointed out that the saved Common Clock Configuration of
a port can become stale after a hotplug. Patch 1 handles that as well.

Patches 1 and 3 were tested on a Dell Precision M4800 with coreboot and a
Quadro T1000, as described in their messages. The Common Clock
Configuration change in patch 1 was added after that test. It and patch 2
are only compile-tested.

Claude Code was used to write these patches and their messages, and to
run the tests on my hardware.

Rosen Penev (3):
  PCI/ASPM: Don't save Link Disable when the ASPM configuration changes
  PCI/ASPM: Don't save L1SS state read from a device in D3cold
  PCI/ASPM: Update saved state of all functions when configuration
    changes

 drivers/pci/pcie/aspm.c | 68 +++++++++++++++++++++++++++++------------
 1 file changed, 48 insertions(+), 20 deletions(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

