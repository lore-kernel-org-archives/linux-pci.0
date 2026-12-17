Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797490635;
	b=SET2OY8nA/nyQ+q8Eeqw8e/mgx8GeXXiFbeFHaq1qRlU8U2pNvWphACw66xnbXJwi9yd
	 Xml/+jPL0f/frWC1tdZ4+iHP629MZqdEyr0aD2mIwjUN8KE1xha4jXjmZLi8yOWaUq5fY
	 j25iStNPBMbhMvTagiAmsKaBDXQMU0BrCzqApnUr1xk4THadXTosxq5vnfU7VYEQe3sGJ
	 tJMsx6MuZ8oB3JPuEu1xHcOVpEUgTNsBt/u5LvrI8nP9urHpSr+mz0gx9aYun0IV79cr1
	 m59LaCKs/8mq2QWjiYPb6Ebxs/Fgg/O0pmHtn86o7VTcsB0VeK4jwFpqN98FnAa/XHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490635;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=i53ItVLyeHL1Bqt56NC3kb7Kjw1nysz0Rr0EUowa++U=;
	b=e9erOUYTD2QMSKpz/bICI6GPHp/A3LwotwPVFc8qPAfvD6jIawzd8BuRZaH1aH70ZEdF
	 ewUxoEME2jRzKqRiaDrbE2hFjyM3wObToQ+0s86KJxo54qfbJ26KZ6H0Y0jCkY/btxdlg
	 ltF5i5/TAewMCmwmO8Il4BvbNi6ZgmqgiB68EK7SP4/D37uE5R04lLa25txTX/ldtMWhf
	 Zbw9zszpZ6qNilVcy20THAy60Hz1l3fIC+uGZsTcFBLxMdgE+zsSiKVZFOw3zn+A2TISb
	 uxYj24rsIju3UN3B0N5clcakqcIIYJ8DSu72AV+15+UzK80mTQncMVgTXAxram7S8ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=Dh8ihWv8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.16
Received: from sender-op-o16.zoho.eu (sender-op-o16.zoho.eu [136.143.169.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242AF606A680
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 06:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 242AF606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=Dh8ihWv8
ARC-Seal: i=1; a=rsa-sha256; t=1797490627; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=YjCB2clvnPnE4g0pZcPmD7MYSh7f+XsJ5utDn3K2AtoHjnf5ECAz0zR4ImiFpZkO+XvE7Tk4fH01XTjYdAgMAN61TbRpMKt1Wg65Tf88Nj3MkHm7ljK2I/uPym+X02UpHIRHrgHHz6yr6c0Ns0r6KCZ+40VfyVOrjR99FEhMpcc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797490627; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=i53ItVLyeHL1Bqt56NC3kb7Kjw1nysz0Rr0EUowa++U=; 
	b=TfCcepFPz6etVm8EpCNXLE+CcTu64LGQ8X4nODWHj0Pmeh64m3NaHjOvi8Fkvpqqpy0oVrPFJ50VdIhceWwxzuKZ0yHWbYx65CLG/p3gGHxEEaIu+OpaYb/nlQosdHkuNBRmG1Fo3OSc2gduns7rIXXoMvosa3uvZZHpnK+SoUg=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=Dh8ihWv8t5EzFXPKlECZXRsL+2B5cfVznlfudfx2tJUPX/s4z/b+fDoCZ51zOW6sjf6S/+nkg+6v6z3vjsAKEpz6DdzAkcbs3e/E1QzfZr2Xq9VItGQA/rhwSNuR7zTr+8AhVp8RMyrg9XvoK5obbnJgbnzirDbchXDM8P9ryrg=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=i53ItVLyeHL1Bqt56NC3kb7Kjw1nysz0Rr0EUowa++U=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797490624768401.16501243951063;
	Thu, 17 Dec 2026 07:57:04 +0100 (CET)
Date: Thu, 17 Dec 2026 08:57:03 +0200
From: Igor Velkov <iav@iav.lv>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Igor Velkov <iav@iav.lv>, linux-pci@vger.kernel.org
Subject: Re: [PATCH v2] PCI: rockchip-host: Fix hibernation with endpoints in D0
Message-ID: <20261217-083725-re-d808f4c8@iav.lv>
In-Reply-To: <aab60e22-46bb-42d4-9d6f-80417a1e1cd2@oss.qualcomm.com>
References: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv> <4da56019-c0c9-4e2c-a365-e4ecabf1ac45@oss.qualcomm.com> <20261216-203601-re-fb0395c0@iav.lv> <aab60e22-46bb-42d4-9d6f-80417a1e1cd2@oss.qualcomm.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 10:06 +0530, Krishna Chaitanya Chundru wrote:
> why can't we register with poweroff_noirq and keep device in D3cold after
> image is written?

v2 sets .poweroff_noirq to rockchip_pcie_suspend_noirq(), but on RK3399
that phase does not run: it needs hibernation_ops, which only ACPI sets,
so once the image is written the kernel calls kernel_power_off() and the
board powers off. Freeze keeps the link up because the image is written
after thaw.

> Then why do we need to powerdown phy, clks etc and bring it back on
> resume/restore ?

On resume, only if suspend powered the port down. On restore, the port
is as the boot kernel left it, while the PHY, clock and 0.9 V enable
counts come from the image; devices.rst says restore_noirq "must assume
the device has been accessed and reconfigured by the boot loader or the
restore kernel". The boot kernel may also not bind this driver (it is
=m in arm64 defconfig); then the clocks and 0.9 V counted as enabled in
the image may be off.

Igor
