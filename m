Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294567;
	b=G0ikV7PcAKwwEerYGwglBumlOFgFoEj+wYgyhMdlERa8WGhsm2Tiaxogy1GLKiPmWhRN
	 5i/pCa9pie9DlSvUPbE3T8fX7RM89s8YRByPqiyXBu/cXd2mb1V8kmnpvQinF14eO7PSg
	 HqEbMs80n8Z2tgOh9q5k13sEhGo9BgY+yLE/1MolExhfs6KIMSMh3ED4LT7Ih942AIlQc
	 d0u7jKBXuIMv+gB3RCp0sDm/XLt77F1m9XnJaHSWWVDtPoTWXj+I1y0MC6n0yWpGP7Cqe
	 OkHTGnKEj5oaHbq0OgSRI9cW4TUahUjc8+5QZVMljNd9jrSxam3YqkeSQy2eirYDoCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uMjdYHLifjHTrutwSwJOvpGMvTRY0UofBzMcqnnEzeQ=;
	b=0SpD3NXvKTT31RWrY9oNo68IWSvnDjGxIikIFU1UaYdGq+IHlIpIYFsRSMVJ2vmf8omG
	 nIxcE3ZBRZ7NoKGG15+1KERQ0wKzs1TXBvTNYAxvDEofLLrIqGOLZ7eCRlCZA70zbW1WP
	 kg/StRwAKl/CJDVE6XXuV9vfJQNXzwHuCgvd+5KHNPFJpPCDBayvrKvlUb5f4kvQOF9yB
	 KGMHSWP3LBthYECNlk/LcqOivnINwroYrUsjm0uM7ieirsmga/unyETIXMWhS2KxlUkDP
	 fGzadMdkAq1XD1bV0qbyDn5Bo+mTkrJ5XQUP69wJFRnyjr9GlNNgr8wzNArF8cydHfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7a8qRsz;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1951606A336
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 10:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1951606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7a8qRsz
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2e9ae391a05so6202865ad.1
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 02:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294566; x=1796899366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uMjdYHLifjHTrutwSwJOvpGMvTRY0UofBzMcqnnEzeQ=;
        b=E7a8qRszUmLXtuicTgohQfO3sMCGyb7myf10UfipCHknV6zQfA5ilJz0qGpdmnH3mw
         ReBc8w5z8PzyxDJseuJ72bvPye3vtuK+ue4vo9CsctArsaKCxwL5L7vN4c2oSUmhOkCx
         zhDOo80Rn5bi0lbDxiC+7WBSv4HgeM9u16qKmBfCdvTRyOQnJA6cfbIMVq2oJ4Hdfrap
         biQxcu3eKA1JZdDaDt1ooaBZsfy/Dxyl1iDYtfskbnyQlc/dcsS1iEyo3sZ/ns4D/u0t
         FFj/uI/oAhjq7QA6YR4jMDhenlrJwrOHntF7tedkGV0pv6JJ9LB6iybmjIJH0Z5QxByC
         FYmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294566; x=1796899366;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uMjdYHLifjHTrutwSwJOvpGMvTRY0UofBzMcqnnEzeQ=;
        b=dnGg8nuoOo0xtuEdhLo1U4gOJQtC/JS1Z/oKmvYTJ0Zwkgn/xpVlKkQDxo27xvZvIY
         Wy3MMoAqnEQpIgvgLmqtDrYekMPAMH5l2qe5WG4Xre7kiItrF9+dOm0oDvZ5I72ZvtVS
         e1pNaZGRsSPSRGmzw9kQgmta6pb02VYxpM+DauokR1TRQAQ20qYuY+A/2WT7926SlbVh
         cDNE7Itl4JTrT4xXlaN+xVO7k3XK3OBWbiGUUGMC864bM/e7ad4QZkUf7acAIVS1kl+K
         tmb7sSW9yPOr/xkR0OoNIf6S0DOTPGn7Kw/sqzVOjEYxzKKKeu3tNgotbNL34ZEVBSGO
         NLIg==
X-Forwarded-Encrypted: i=1; AL+hErGhOJH5moneaXGkkJRXedCWXHJjmbe+cj4LIEprk/ngD7Rmn1hfo3cvrGNZYyGuYOnIt3IWiAIixJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DbeNwu1FI7sNdPzMkRgSZ4Xcq0lGnJLiZxOdV0sFYK66KlMF0
	tC96AoF8UASVALAfgSD/LPQKmJWWyJqJtuP2WPdBiXPRXth/pEq+mLs=
X-Gm-Gg: AZFdTZdQ5hMhCVsCFTmHmMfRVrIazD9AZcNcbiOMcdlZF039WCk50yQUqVbvMCMAz+q
	ujZtWLSwQuNZxgdZL1bGrZdKkwZieOeFqCRGgrx30FQmTqvkjRbilebzZlaE4sUv3qvMZOdqbDc
	lmHdNf87bU65ilenIUp3mlduqY+FAy9FhEWMmEeyoLACaiuOjMMq5cgs4zClcHi9iz9EM3d4JQn
	ZOaz18HZetg6jBTT/xi/TSXBbUeOmPECBgToNhbYPDYn1oUyrWrEkFMk1DhXfFaRubDbiiuccd4
	z0bahUo9ROnakHxUkebxbojGXRIiHc0xLCWDtWfodaKgcefiGn04RKgVQh1YFuAh7cPgdRlLYaL
	s0Eo4DowWzmVUPUecRh16gQar35gEIXfyjhI/DRBCZ3/1kyVeHZrZW2JiNtz1aYkdOowK4/8FQr
	QSjHCN+qQNj7KROe40uuaHEoUt3XtEncrXDtF7IyR07xCkTJi71SclidlG/eQYM2nFAqICqqLqd
	HwZBqPcvdiyKTzn5SqIk2a4hfhxyP0+uqmDSO/LRCTE3Ph0gMC0Qg85SyF+8ntgF1mpK4Y4k5p7
	D+MK4o5aVIKnONkbkCwpgf+8EmIT+UJwPj36pX18ryPqeNHGGavutDo5CyLuEGTbRgvC
X-Received: by 2002:a17:902:f685:b0:2f1:3f2a:d2a8 with SMTP id d9443c01a7336-2f1970dbf05mr13669135ad.29.1796294565957;
        Thu, 03 Dec 2026 02:42:45 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1542d2db2sm60132705ad.36.2026.12.03.02.42.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 02:42:45 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] PCI: mt7621: Release port reset controls on probe failure
Date: Thu,  3 Dec 2026 18:42:38 +0800
Message-ID: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
X-Mailer: git-send-email 2.50.1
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

mt7621_pcie_parse_port() takes an exclusive reset control for each
root port and adds the port to pcie->ports. If a later port then fails
to parse, for instance because its PHY or reset GPIO returns
-EPROBE_DEFER, mt7621_pcie_probe() returns without putting the reset
controls of the ports already on the list. A failure of
mt7621_pcie_register_host() returns without putting them as well.

On the next probe attempt, of_reset_control_get_exclusive() for an
earlier port finds its reset control still acquired, warns and returns
-EBUSY. mt7621_pcie_parse_port() only treats -EPROBE_DEFER as fatal, so
probe continues with an error pointer as that port's reset control, and
the later assert and deassert calls warn and fail.

Jump to remove_resets in both cases, as the mt7621_pcie_enable_ports()
failure path already does.

Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on linux-next next-20261109 (630059a5a632).
Compile-tested: arm64, GCC 14.2.0, W=1, CONFIG_PCIE_MT7621=y, COMPILE_TEST=y; baseline and patched pcie-mt7621.o, no new warnings.
No hardware or runtime test was performed.
Hit when a later root port's PHY or reset GPIO defers (or its DT node is malformed) after an earlier port took its reset, or when pci_host_probe() fails.

Independent of Sreeraj S Kurup's "PCI: mt7621: Fix reset control leak on PHY initialization failure" (now in linux-next as db7c929526a3), which covers the mt7621_pcie_init_ports() path; this patch applies on top of it (checked against next-20261111).

 drivers/pci/controller/pcie-mt7621.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/pcie-mt7621.c b/drivers/pci/controller/pcie-mt7621.c
index 79f973f8a605..2e5f42cbefb0 100644
--- a/drivers/pci/controller/pcie-mt7621.c
+++ b/drivers/pci/controller/pcie-mt7621.c
@@ -495,7 +495,7 @@ static int mt7621_pcie_probe(struct platform_device *pdev)
 	err = mt7621_pcie_parse_dt(pcie);
 	if (err) {
 		dev_err(dev, "parsing DT failed\n");
-		return err;
+		goto remove_resets;
 	}
 
 	err = mt7621_pcie_init_ports(pcie);
@@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct platform_device *pdev)
 		goto remove_resets;
 	}
 
-	return mt7621_pcie_register_host(bridge);
+	err = mt7621_pcie_register_host(bridge);
+	if (err)
+		goto remove_resets;
+
+	return 0;
 
 remove_resets:
 	list_for_each_entry(port, &pcie->ports, list)

base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
