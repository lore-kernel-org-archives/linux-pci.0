Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868826;
	b=00UjURZYge3REy6hLZv9RqsNQOPD4W86vHvA1zoxte0/5B0hA1d3R7BE+J1DF3uOn3nk
	 CZWJuX/AWqZWvYt1lv2PPCAlOMQz/qd0qQ4PTugGf0URM+7lXi7gD/AEBqli69VslDQRD
	 WO+Up/LFty1w8Qe9VJK0rqSJSpNy0IIJi+QDnhllEbI6StHEEAgiSrXoLO5pr5fJ+2+FO
	 Nldw/Xvx1NXywAZrGcA7FkHE8BBel8JsP1OkQunkSyEqdn1fhDTb15mIlmFjQPvGsaBuz
	 hQxs8EOTZJUEq5UAowGTrS4bTOxIhCs0gbp1p+5itAQKjtydQ+BrXWz2ANJD8GavIBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868826;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1ibr0j8jLxOOwH4Buk7+vOe7It2ApmzbtzMw3SErL1I=;
	b=uSJyAuto59XfQtkgjFRvFKUHmRtENdbTUD4SNxurGIvrb4Uk6ood64/hBtkFA+DpFRDB
	 6v0qFBeP9ylNfUfeuH/qwRPIsqCgTTwrmcLmyztvbL0E2w0WKs3t91+E3X3dSJoAkidal
	 MLG8F95surjSSPrX6s6ogDJwga5nVd4D7IFozgG9dU1vy1ZbFQ7V9XF7vl5xq3Z969MUe
	 h+Es4Z1wET2JtnjvLd/fJfy/S9iiqucjea017XsnkzSXA14rEASBuMfh689kVL/b4Zp8Y
	 D0onXyee+n5pUNXufFJlxTXibDmTPyBf35KBd8F9dcBGMw6iNKubLOEt1sdvDQWWrmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NTibnPMC;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0507606A335;
	Thu, 10 Dec 2026 02:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0507606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NTibnPMC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1i
	br0j8jLxOOwH4Buk7+vOe7It2ApmzbtzMw3SErL1I=; b=NTibnPMCr1guFTE2cf
	OPi+r9oRpsMZcJPmubo8HXaEXaO/Fsa2pa7OUO2VfikD+ozVWtPE1/50GfXC8PSZ
	W8kSRuFnaUEQYM8SKpvV69IPzVQ9S4r+8hgpnpmglphQSY37vW8atmAr15lXTUfK
	VkdP83mmGmX/xVfDfAkHRhQ9U=
Received: from Precision-7960.. (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgC3p3uxChprEDsvJw--.41190S2;
	Thu, 10 Dec 2026 10:13:06 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	bhelgaas@google.com,
	mani@kernel.org,
	yue.wang@Amlogic.com
Cc: neil.armstrong@linaro.org,
	robh@kernel.org,
	jingoohan1@gmail.com,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hans Zhang <18255117159@163.com>
Subject: [PATCH 0/2] PCI: meson: Remove dangerous MPS configuration
Date: Thu, 10 Dec 2026 10:12:58 +0800
Message-ID: <20261210021300.1804221-1-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PCgvCgC3p3uxChprEDsvJw--.41190S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKF48Cw48Kw1kKrykCw17ZFb_yoWDGwc_uF
	Wvya1IyFW8GFWxWrnF9r92kFyUAw47JFyUKryqqF43Ca4xCw1DXFykurWvgr1rWayqywsx
	ZrWrJr1ay3yxZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUU0tCUUUUUU==
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6xMQs2saCrNoQgAA35

Bjorn pointed out that the meson MPS configuration was not merely
redundant but actively dangerous: meson_pcie_host_init() set the Root
Port Max_Payload_Size to 256 without consulting the MPSS of any
downstream device, so a device that only supported 128-byte payloads
could receive a completion larger than it could handle, resulting in a
Malformed TLP error.

Patch 1 removes meson_set_max_payload() and related code now that the
PCI core manages the Root Port MPS correctly.  Patch 2 is the cosmetic
rename of meson_size_to_payload() to meson_size_to_mrrs(), split out
per Bjorn's suggestion since it has no functional change.

Hans Zhang (2):
  PCI: meson: Remove dangerous MPS configuration
  PCI: meson: Rename meson_size_to_payload() to meson_size_to_mrrs()

 drivers/pci/controller/dwc/pci-meson.c | 27 ++++----------------------
 1 file changed, 4 insertions(+), 23 deletions(-)


base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.43.0

