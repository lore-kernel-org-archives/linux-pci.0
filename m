Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946100;
	b=d5iCyWoq43xXnp4bXwJSC0MzIsRJa24qmubaWBsUQyu6asNrXn5xzIHJNcGwK/4zlpxX
	 ABAtg3aXNDW7fFgM94rBaakYAy5Kq9hUZ0yzA1ePYpsOeaoKja0h3ZuRvOMxD92I3hkUm
	 qs9EW5VErytf3893E1U3tQnaxEHAorvtTm0u2g0biAHhVH5J7KKMX0Y88NETeBO70RVpY
	 tjUQCkBYvVN0O5VGNvBc5GGc5aDVXT0r5i+kZODWTw1D6BKAOb2pAPCytF0kFNXQ5K4Aa
	 7yNAe+PU8eFkVUD2VfhScQXDVAQgp6Yj2v18OxwDZqpv+5dV46nQycrsUHmnOX2BSjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iBiFZShG5Rvrld4FDcuSvVsjDpKyvWOTdi/GDYKeHSY=;
	b=HUlVXexATuxta9aUAxG5hkM4XqMgaM5A1wV0wGlQdZzpv7RiP1ufuGg6HHEeiMzZKEgY
	 a0yt+/Z0/k8n1xrLysoYS2ZTAJQrSVtsL56BjtkCGMGFUbZggeUuXYRNfaHnu8k6kaEDq
	 EW/CKAhHjRU/FMpjiAzlyvdVADMVjhQN70CboIwSZPeAmynoiH4k6NDcE4PWJfLuVXdQK
	 zYE6jyP4YXJ3OTKK2nrPtsY3JZjMgtDaMWKuDU0gByUhYfFvOZR84DHkxxc6Qk32q++IX
	 37I0hUOACgVH+pXF+mlnPCu8pc8JPY9/GiXde4Ln+gDHcymlAqnIODxI+iEh82/IH8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntkxtvrp;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACB0606A681
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 23:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACB0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntkxtvrp
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-18818daa3e7so33555c88.0
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 15:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946099; x=1797550899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBiFZShG5Rvrld4FDcuSvVsjDpKyvWOTdi/GDYKeHSY=;
        b=ntkxtvrp83Sims0YFoOcx9OS3feMj8iSXrLIGYmtx6dFtiNu7sJ7cI0bPtuj6Dg82m
         Yw/ZO3EqRdJU06NoWX/YVMhNZE1eGgHf0NvLHr89KAU7qPgFsyu/N2zH1DRyi1Is7SYn
         pGAZQVxLtVAYb2jlt08UMWfJsLfroIP0BznR4Y74r15FV9bu4iIgWVenBQ0UWbSr+nLV
         7YQkyXuBMr2NvoBxjKE1r8Iql3qN9Iy/lxEMgU97vqU8G7IUlYUQLTgNG6rXviZlTgy+
         9oquVc8w03tg+pYrg/Ink22g5fsaMVCHUuuYFn0x47q+KLvh3DzlJIS8npY46iO+PGji
         +Vdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946099; x=1797550899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iBiFZShG5Rvrld4FDcuSvVsjDpKyvWOTdi/GDYKeHSY=;
        b=Fh3ShKF/LAXVqlKQQQKb15bduDs/XR+DtuxdVd1pQ/ADQVqks4+ZK7bh6N9tKWVCiA
         IJHaZVFb57f2Qnp8h9kqu5HFkJE0dezxNzZGe0JlaJjzhJSkPCAFS1562Dub4nobvjIj
         EtKiUWX5kQW8/wgfxnAvh565lmvyf28fzgwOjT8FiDcZBv5v0hLzj0fWXO+zfLg9O+XR
         rSp1/V4hnLu1Wn51xTIIjdLpP2wo3hkyzmmVdUeG9SFhAenXQzhOkDAzpPg/BTx6QAWl
         4ZT9X3ft/dLl0DZ2LtnDs7FDqn8ccBDbPPxq9QC0vCEzHaq+DrVZEpjxmpBmloh/jnWa
         6feQ==
X-Forwarded-Encrypted: i=1; AL+hErErk41GwumedXZM80B5/anKgDTk0QL7sJG4J+fuAAmvbz2MS4VRaG9U2z8LSzYjusOq7OArQDuXZ/M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu7MKZNjshDqBfdPpgzGICqqOgKnnyE7aL+xYU47LYsriMV6T6
	qad5bBONvwNHiodIclA38ordqjg6dEfKtvOUayncWVL3esbjRFxR0geP
X-Gm-Gg: AZFdTZetxJl28l5AoWkybvkGGprRkd01vTWE0dxnbdeuQlJyJyLUY5d7AZFIG+vNCkw
	/RMFIcMMVlWS6c3Dq0ZtOcpwXxnZvv3J1kniYN/sWrBR0kdNLyHjlxUZ19GFtj37C9Z5ICUy4kh
	iunRKlQT9jacsIYb+Hsuv/PwNh5uWOc/Wly5ubTRJlq7tPz8Wh9G4R2vL83S6tnXsuYjISlY8DG
	x6t4Ld+4rWTcSnfgVgrhu/j78EEZ8JnyhIzkXvHSmfYxeK0AB1bb7qGdyx7aTFUaQrrIat/8EHC
	GbHrrIpRIBQfDSYtOG5OWUJsrQWt/1I9dueEy9aXsyZPrUEuvXY2bVLoofwvEV+q5laHKNFIZvo
	6/zyFfrEGsMrYkhVL3bLF68YD4aSQ6zVB09DW3FcqkQwvydzTKHm3WTlfIZob1vmkA0YqAXsbfE
	VLXFSRqF/UmgcLx5rCmhDb0c2ukQW+6ZE9G92rZNStW+MEKr4MNo1dK1I+pjlfQIbSkTWcJeYF5
	/x5uIZTE366qRZ/IPufivzepqYCLqqe7Dq4+scZQU1gQsG7pC8SNFAene4KgJHPkpRbF9pkrwEV
	e2P+BXQIMNE2+d0h5GuvM61NzTUVA8e1TxLI021eeqmAcoCjVTcmX/tW0E1akUjNvC0Yt9ViCHX
	M/ZnP/EFDeZ0RYIy5G+HuJBOJOKTO+tmM+jDvCkxLrUGjM9T9i3vM8SwwPNXXfzfoqPJeUA8XIh
	zA7AEdMNtVKy507TdEOve/y3lX5Jq+V6SRiH7p+r53uM0ZfytLpvh3pLIXRP7k
X-Received: by 2002:a05:7300:dd03:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-389e3a12f5emr518975eec.15.1796946099445;
        Thu, 10 Dec 2026 15:41:39 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4ba6sm1014192eec.23.2026.12.10.15.41.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:39 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 2/3] PCI: Export pci_reset_secondary_bus()
Date: Thu, 10 Dec 2026 15:41:21 -0800
Message-ID: <20261210234128.373447-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234128.373447-1-rosenp@gmail.com>
References: <20261210234128.373447-1-rosenp@gmail.com>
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

A host bridge's reset_root_port() callback may only need a reset other
than the in-band hot reset for some of its Root Ports, and fall back to
pci_reset_secondary_bus() for the others. pci-mvebu, the next user, can
be built as a module, so export the function.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pci/pci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 50e8e248058a..db723b89146b 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5093,6 +5093,7 @@ void pci_reset_secondary_bus(struct pci_dev *dev)
 	ctrl &= ~PCI_BRIDGE_CTL_BUS_RESET;
 	pci_write_config_word(dev, PCI_BRIDGE_CONTROL, ctrl);
 }
+EXPORT_SYMBOL_GPL(pci_reset_secondary_bus);
 
 void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
 {
-- 
2.56.1

