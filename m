Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869103;
	b=Lg6tW+enCVwVq8up1fviFUmS4XSYTSlUaEi4TThmm8oZkk8wmnuLCF/+RP3XuguIPtia
	 EExP7NJ5nj0oFo+h11fOkl1szBOqSPVZ85A70AB15TdrCfW/u9LV95qbrF/wZosbFwQvB
	 w/cOFnsO9hYLwpZXSo5Ukd0U1CYYDC7mKDbxA/iagWJnFXghVqjaQlZWrksLvWVz5Uxmq
	 F9nf2qDlnWzV+99ugrlP0psUua2jYO82lKv00pI85nslp1iIvjVC9Vq4hre4E01zBMDMU
	 Xm7VXbayp3tD6K7MwZemU426gj8wZKD1SXKb/O7vib/Xo6A+SDnG2HUhoiuMioL+Bog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pz30btfBGwC3foWCAgAXVcS7nxVSG1p2DgcxVikNVWI=;
	b=K2DzVqTZHPXokZtMr6pgw8N0PXVKX8jFPNlqpKkrX4dxvhpRLkASY77OOfqlIhhZOLDV
	 mLwvG/qsHi6Y0IAULE1BWCIUyy+4igghiHv7IrXk3KoK/0YzkW8kb1j/QJmn7+NcOzvaX
	 PJJ6Wxj3mhd/qoNGNr2RL1OhOQnoWyB8XYC+5TqJPhFvoilcbramOlbnXxGIrhhau1Oy5
	 rsPe2IreNotke0WzQhgp9tK1/kQxjcLVopwrPPz5f8zFhWh5VQxJW9ivJR55XvRrUJvng
	 8+X6ajVTDmJXevH6XWLIeOau6j6yFDo0EJ0FsKFyoFIj33xE80N51r6yfzc3vzSal7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKy4Azns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF9D606A336
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKy4Azns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD8B51F000D9;
	Mon, 21 Dec 2026 16:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869102;
	bh=Pz30btfBGwC3foWCAgAXVcS7nxVSG1p2DgcxVikNVWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KKy4AznsHEsXlucp6iGnoMxSkSXqRttFZ2r9cOa/fxlRQmrZoOkTCPH2ZL3bzJgm4
	 shypCuu4FKe8rIg/GG22MdT4MqzDnf7JddwQcY+RTpuYONL3DLgzUprX/HWrhrmui+
	 gys172POyjYUNfrt4MbGipeKfW+Hk9CqFqApaQSyTybMA/5MNoEzqj0WkhQlixEa53
	 FdWrcnnaW8hTxCWH/D2J1Kpyg/8wMxORpU+zGZdct4CmlTmZpdKmFHOLYRm13WPTxH
	 4jj/3w8afUMeV+qvEbTDZMaAeaZthhHfAwudbWTiNS4so/XnjdMvg5qqZTdhJaoBXK
	 noQLInKGSYfBg==
Message-ID: <sashiko-outbox-281916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] PCI: pciehp: Handle a populated slot whose power
 control reads off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fernand Sieber" <sieberf@amazon.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221155332.92609-1-sieberf@amazon.com>
References: <20261221155332.92609-1-sieberf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 16:05:02 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("PCI: pciehp: Return -ENODEV if Power Controller Cont..."): 2
  potential issues (2 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221155332.9260=
9-1-sieberf@amazon.com
