Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411630;
	b=nf5AUK9mlCHf75g2p46QWC1PGHTnWKm+WyokzorOjK5bUiggF47+HGbv5mkM1rIi+fvp
	 zpVsO4/duToJ7OT3PMwp2xmrhBRUMs8BprENwtGGqTLkT45bn1IzVZptGDrOelszWaO5L
	 xcRaZvJFrmghWdDY0LdNX2SzgeP1W1kvdG7K2D/5JD6kvk18Fs+qrBFYJXIcNtR1pQAn/
	 HXjjvpSkh9eVOZwlLUJRHXtYA1mMBPVQMY7jkpyuIY3kKAkl6NDZefhN/HKN6GFLed6It
	 MGvpaJgQTW+Ln7r4mk+gs9hh6sS1vWfWW8y8TWaD0Qjy76/zjfGe1bT2ZS7Jri+5SvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QukDj56k+plHih5vgdnQY1/Lt8kJl0jCyPZrkKGdy1g=;
	b=iuCBINGZt/Q6Li9nv6m+SLZhfx8cHkDHFpsq9RZq9kkPHlsQpJ1uzEl1W5J3vOHdwikq
	 Ogkdln291JKU7VVzeGa6qz5i0nQXlJrIXk3er9KY9oMNStW+GLNIkBwmCrQyByg2Tx0EF
	 kvLcgnielTLX94TWudFZCQMc7wHp2lo8aZnge8vfFG+GPVsGcjm1bq1NjDpIfKGsMa45V
	 DljLL9L5pFUETRhf7wjW2++F6xC0yFbsLRrrw3k/2iOx9ejdDdz/8Gl0UWtPcnePu1U7z
	 OT0igSQFlUopkVc/Hc9Fmfj+ZgaFiydDHw8SVGt84/WIWLicpRVNM5ni8/1PZWLR00Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6W1QCjA;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22DF606A6A8
	for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 22:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C22DF606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6W1QCjA
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so27833175e9.1
        for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 14:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411628; x=1799016428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QukDj56k+plHih5vgdnQY1/Lt8kJl0jCyPZrkKGdy1g=;
        b=B6W1QCjAMFQcPqhyHgQTngTkq9lWUFIh0KIwBgEL6fC2bkFg9SZtmh9QF93uIK/O2j
         L0m2E+vS8u37CWi3TFUFYfrq1PB4/xkv2wWhOhCORHdUHs7Ohq/Apk7Sw5+MNElkV0/G
         z+YDtM1f5GotDYnbUThnUq0s8rgdhix4D9ud/cK36qZ5Y0INrapguaEa1aePzLJb8jbN
         BqRH+zIb07fNs64gMJIYUP+EhHRXjjDzgDbhNm6yRqyfUXyBaWJ0GfkUwQAh0n5Igzpe
         rmbgcjeowsSAnf4yo9OxKPLZY1pppqYoLkSK0Fs7/blJ39LEAnGtySvwy/eVZ2oFo1X4
         udiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411628; x=1799016428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QukDj56k+plHih5vgdnQY1/Lt8kJl0jCyPZrkKGdy1g=;
        b=LkUZeKFmTLXUpsfw3s+L8sXZKqrZjs/VgefnUcJPRP4jB9T8evkde7i7VC/L/cGasf
         xkyuz+pbe+F+EPLoqRChMZc7JlN0QOpzxvc3/8890lVWHdZCP2WIEOU9bniIq6ieC23t
         5XzFEE5BWsQtXeUi/QcKyLZfIyJoIQoesSgbdLmO3Wrhk6XdvEnJrf/OeQjlTKWwM/ur
         x2+YgGFlMiCSS+rn193HLgvUPLHEoBIkbyNjSIx0qXDd0gncNmdVanjWFSQUZ+Rh7PAQ
         7SkOJdu5x+nVzwslWceqmkci6+FsgcUz8j3dMME56P3kacU8ozT7cjESpSyMJjzZxgQE
         CN6Q==
X-Forwarded-Encrypted: i=1; AL+hErF6Wyl2U3B4UdxRUNESe0MugnhY6M8pimuncDBlZahjSGuOZOwYEFJUAGVrXbbetFV4u5w5kSQhjC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSN5ZmoAYhwLgv9qCb+YcIuep12RBp+RZt1DDj1sC+9rn0bfHQ
	FoguSYZ4CdB94HkfqPMBxWAC6+n2sFXMc0QwyHHPBdEMzupxGNDuu/cS
X-Gm-Gg: AZFdTZcLeULGcUL1DcmHi/7h4xAtUvOYdeK7d+Aj+QCLCJVkTymApY01DZpJG9gqFuc
	elURVFGk0kL5qOOWjciq4ZDeDj9ySoHQU/wyPAGKK2b2ItWUuk1ygIvKb4RvJ8lE4VMlpD7DqcT
	5Mb6KXIiJhdOb5Mda666Tdsi/Ee5AEY5LZ/kT/a1z/VOfaRkezqoX+kD3tmMUilZ6mTfDEZVbjA
	gqHRCOGQA8I9qLQW98/iTvY0Xc3UIw5Bh3HmuRyOwYnhJZicTL1+RzACOs+1AwwAz+/YDUaMhzq
	zUEMAc469zghdGm9rwgwHqBXoASXyHPAduuMYn5Q3FfIdGV91Zt+aiBdXjqXRIctddigF/UTL35
	WnwPZ3UxZdE40pGNP9Oijs+33/7HwkKisIDrg7AF97i17JGyyEwfzyA0IotO3faLe5It45QHAgw
	NvpcKqUSRENwt1TeGTrnwjjxRFKSRwH1zM7XTq8QFET2Vugr8WX8NgIsEVtrCSOMu2gRa+6kZLs
	9erEQL3nUsg6XWNugFoGKWUuSkmLcHVqt45aCjf6LirhnMSRQK6VZ+jTW2Tyz1cY6lDuuH++Nd4
	l//3sBQQut3PQ+CsiXoNMm55opO8ou7bw0SAMD+q3Cl53lKIc8+eng3xdmNFDPT/zXecot6Jdox
	8Ci1zlJ2Z3r7GWggRd1jndMcA4OCUQJI/ySA6dK9l5vZQrQZmEODQ9Us1B4YGZ5Mqr5Yfh+JbYk
	LXAjrDBRH9ZCy1M9P3pzjXlRjASfSoSA==
X-Received: by 2002:a05:600d:8492:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bdcf8b5ac0mr206450975e9.15.1798411628218;
        Sun, 27 Dec 2026 14:47:08 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm384515835e9.0.2026.12.27.14.47.07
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
Subject: [PATCH 4/7] PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register
Date: Sun, 27 Dec 2026 22:46:55 +0000
Message-ID: <20261227224658.152862-5-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Program the RZ/G3E specific XCFGD10 PHY register during PHY initialization
to apply the required configuration values.

Fixes: 8197ec49a206 ("PCI: rzg3s-host: Add support for RZ/G3E PCIe controller")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/pci/controller/pcie-rzg3s-host.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/controller/pcie-rzg3s-host.c
index 1edffe0b90fd..551206bbb153 100644
--- a/drivers/pci/controller/pcie-rzg3s-host.c
+++ b/drivers/pci/controller/pcie-rzg3s-host.c
@@ -1392,6 +1392,26 @@ static int rzg3s_pcie_resets_prepare_and_get(struct rzg3s_pcie_host *host)
 							      host->cfg_resets);
 }
 
+static int rzg3e_soc_pcie_init_phy(struct rzg3s_pcie_host *host)
+{
+	/*
+	 * Enable access permission for physical layer control and status
+	 * registers.
+	 */
+	writel_relaxed(RZG3S_PCI_PERM_PIPE_PHY_REG_EN, host->axi + RZG3S_PCI_PERM);
+
+	/* Apply XCFGD10 configuration */
+	writel_relaxed(0x05dbb800, host->axi + RZG3S_PCI_PHY_XCFGD(10));
+
+	/*
+	 * Disable access permission for physical layer control and status
+	 * registers.
+	 */
+	writel_relaxed(0, host->axi + RZG3S_PCI_PERM);
+
+	return 0;
+}
+
 static int rzg3s_pcie_host_parse_port(struct rzg3s_pcie_host *host)
 {
 	struct device_node *of_port __free(device_node) =
@@ -2123,6 +2143,7 @@ static const struct rzg3s_pcie_leqctl rzg3e_leqctl_config[] = {
 };
 
 static const struct rzg3s_pcie_soc_data rzg3e_soc_data = {
+	.init_phy = rzg3e_soc_pcie_init_phy,
 	.power_resets = rzg3e_soc_power_resets,
 	.num_power_resets = ARRAY_SIZE(rzg3e_soc_power_resets),
 	.num_pcie_controllers = 1,
-- 
2.56.1

