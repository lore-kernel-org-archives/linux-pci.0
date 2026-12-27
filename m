Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411629;
	b=K8IpWk0BZBNvKgsVrlDOq0YMtcSebHwzCtGFAKLedKCEJGWkkdwxf3oWSckrV5t+PTW7
	 EhFovP9+WrtRMLveopes/wC8/m/JFzkwT89HK6768Tdzum6UdJbHpteZ5kUIK0YBQkWwZ
	 aC8/KwaAygltGzlW/QviwilTEQ4Gt6BWxlH9WQ8janc+XlGwt3XtbhgOedKs104zTABj5
	 s4CjrZINaYtlsgcTL9E3WrtRqD70ZKJgSSufSImtjeQKQakvWuJ2DWCGeyFfvJGyOxZ0I
	 IGlz9GvtF7yyxO8rAu2XuroLsgqZgEsnR8gBKloeqIfzQtNMhQLHTD0A7nr4+CbYy6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/WPyJ3+ui2oSOjX8ac+BpfFxSJHK80v4PerVfpeZCKY=;
	b=krgLHXRBTURpgVDy15nk5kcESQuFM+4UVblm6J7QnmRkW4d8i4h3xkQMSyxe5HBoGZPo
	 1AjPEn7uPqA7ZQCAvu/Ek0iGyOIhblBLkw+MtCjyB8+bCEznXlTCF9xo5NKyzAKLniuIi
	 2CCHGTURr6s2R8DHObw9o8OBVjYHHrs6AnoaVCAd64gzx82Kjh8+jISTTD7gol9IaSf+N
	 zbPbEmtg0Xi7Eys6Eu64hPfrNeUtPRrlQ4mLvz4XKF9vD4DreFcOVpPlPVFjHLeY2y+e5
	 bGVlR+pOpu/Ka+sMbksIXtbJCZeMTjg8JDuMONO9LTDlucRc2l57yUI9lgkLoVT5KlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y48z0Wmp;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF82A606A692
	for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 22:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF82A606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y48z0Wmp
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f157907a7dso934886f8f.2
        for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 14:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411627; x=1799016427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WPyJ3+ui2oSOjX8ac+BpfFxSJHK80v4PerVfpeZCKY=;
        b=y48z0Wmp+RhhW5SC2QXKMDRj4sLSL6SZk2ltn0EGcF38kb51AFoG0JhC6J5Ec/4OsM
         L4A4/+4jMZaVhLJxGebV2Kn7DXpIwp+DKVXKxSoi9MT+TrNI68AHRdg1A0+rDwMNj/Qh
         DuedA20CIqD3GK13HDGOcdns+p6bkezvw8PIBAc4wB9h+QqdUsq88dZJYqXUWfTvmEs9
         c4AyEoyhNxdhJHVnrBTbnsaKivVjCiclV5I8vl1vWFh/su6F8aFKkmDSF9gmnUeaB1na
         b+6+P0RAIgjGbtJq4mA0yxU+Hv2hX63SlA7vguDfYTeR2W+fnoUzlN+VbLaaIAJMpq8k
         5Fnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411627; x=1799016427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/WPyJ3+ui2oSOjX8ac+BpfFxSJHK80v4PerVfpeZCKY=;
        b=mNR65/SwQ2H0tQ4K8IgZZ8V2y0q1mwQGcMyAMfKS0/ihNDSeXDu7yC34ixUMVJ6Ktd
         BJAA1Kpxd/uGTyARyn2oH0gJdmEACs9K1NI1miQPmJnLMe+gC90BC49dcmnWY/qVluST
         qx3hIuF/yKWICAJMf2aENx7qmrgq9qnxcjsdegPIi4cs+XAW15S+79QH12YjsKsC9hGA
         8nw0G1dIlYmTEqjASZQRtvUaTrqQTr+qEx+FTvAlQ0Iw59v1vxqQpMvYyTzUDQPYTxoW
         SMQtguQc3K3/e/8NXHBnR+3RW3bRXUKm+/VxCS6cHyOwzrhkmBgmzTzlzG83LmcuGb+D
         0I1w==
X-Forwarded-Encrypted: i=1; AL+hErEF2yVZ7eKRrpJ0f19WU0yHJ82lqjSh0h1IjCxelTi8CwrlgJlRuXz8fgdBSc9KZQvT+mjU65vyLe0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRZh5EAOY0HZgmtAHClacMa9j5uyCD+83cGn/VS/fRuBzzRdFb
	7yuQn3jxnWjHkpBlJKflQazBUTj7xLhFsgJNRz3R6HmL9qMA4p+TekTG
X-Gm-Gg: AZFdTZcMkexF8wnvZhso6fUzjWZYDEvz0D3NUctIQ00acWDooBzCjDBzCtajvu0+h9g
	3UFTu4BnLBhZ4Tf39nRrVL2JIojyl+IcjZ0zNupVwlNt5yHghFgbDS1og1FUr7IxGvLHImMqS6x
	Q9YWZNVjxCASVba7a7S9nFITwcDYgyQul9WjkikDRWwcMJKSkyBhnWhR7p1pGc9Ui2pf7VFVjtC
	b6umEOe2RXiz7fds5Nz+xpp3jxsMAucmgmP8WMJxNhjyxEW+cMc4mzX/rzyjYquh18qvkmi+VlX
	pmRmkoikji6EkKwSYWi4SqvhMto2G169Hm+wvIGvnOB3gg6ToIBlX5I7Wouu5bFBGxTSndEPym6
	iifnifV9SoiexRSYcJc1pUIqod2te4+YtA28ZNaCjmy1+i7gqxuDXT5JOSaETNDGaEl/AZMEj0M
	r9skdUhNsaiv0smJKc0pJXa8+Ip5+XisQYffxfkMHnz7avfwld+TwOGmNQXN+26T5pnhDXE5NFW
	pm/N0smD/iE6uibyG7zdx2IeIam86jchxgC78kFObGO5q/CZ7Cn+AHCdbczrzi9UOS0dV3LLEcd
	sleD40Qyg3vaj+m8vv7hDB4rbeLPHZUVFyAeyGpjoIzV4p+nmc9u6EVNA85Gba/3bASXxNYZera
	3qpt5v8wTRO1+XI3qXAstPmDxM19MvArk99psnhVrF/c0HD3XGcWHF5t48AFum5KYwDI6tXbusU
	utMeDW8y7HiRiutIQfQ1W5BCIfN8VJYw==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdcf891a75mr296287305e9.5.1798411627396;
        Sun, 27 Dec 2026 14:47:07 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:47:07 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/7] PCI: rzg3s-host: Add RZ/G3E LEQCTL configuration
Date: Sun, 27 Dec 2026 22:46:54 +0000
Message-ID: <20261227224658.152862-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add the RZ/G3E-specific LEQCTL configuration for PCIe x2 links and
associate it with the RZ/G3E SoC data.

Fixes: 8197ec49a206 ("PCI: rzg3s-host: Add support for RZ/G3E PCIe controller")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 313ffea6a57b..1edffe0b90fd 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -2118,6 +2118,10 @@ static const struct rzg3s_pcie_soc_data rzg3s_soc_data = {
 
 static const char * const rzg3e_soc_power_resets[] = { "aresetn" };
 
+static const struct rzg3s_pcie_leqctl rzg3e_leqctl_config[] = {
+	{ .offset = 0x1bc, .value = 0x08080808 },
+};
+
 static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
 	.power_resets = rzg3e_soc_power_resets,
 	.num_power_resets = ARRAY_SIZE(rzg3e_soc_power_resets),
@@ -2125,6 +2129,8 @@ static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
 	.config_pre_init = rzg3e_pcie_config_pre_init,
 	.config_post_init = rzg3e_pcie_config_post_init,
 	.config_deinit = rzg3e_pcie_config_deinit,
+	.leqctl_config = rzg3e_leqctl_config,
+	.num_leqctl_entries = ARRAY_SIZE(rzg3e_leqctl_config),
 	.autonomous_eq = true,
 	.sysc_info = {
 		[RZG3S_PCIE_CONTROLLER_ID_0] = {
-- 
2.56.1

