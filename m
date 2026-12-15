Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=103.227.96.30
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797368409;
	b=WcyeE+VkpIHYKmRiCV0SFbi6236/3qrz2Zr2nVkm0m0htNSYvSPJFQkmtTtrfYJ8lnbx
	 I6gL4crzUe0G6xY6CWR+GSz8z/GGK2cdJ80Vqy/8eKuIICiQdM2y4NBtE0ZcOelAtEekm
	 ffU71K0I5xtM0KA3p4T2P/7XUZ4QiO+sSfYYdF5WxMa/NxnxRjlX4ZiqA7mHTRnBP9Qpw
	 EZHj5USYuSQ8kGtIkIwSoqfdT6/5/4bPdVQBehSMSIijz0umN63Ji3n1WU5Ag+Lyt8aFy
	 Fk7YeiWwsO7dOVZj35X47pW1DOa4Sl56gWz2OW2QWXrdWnuIwlppX/UrymJ3PePwTsg==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368409;
	h=DMARC-Filter:DKIM-Signature:Received:Delivered-To:Received:Received:
	 Received:Received:X-Original-To:Received:Received:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-ID:References:X-Mailing-List:List-Id:
	 List-Post:List-Help:List-Subscribe:List-Unsubscribe:List-Owner:
	 Precedence:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 Sender;
	bh=Wot1fmR/JAkvtPditOsPDuXBGoInKehZuxEq7lGZI1E=;
	b=MnEYXiR43LUo6/OHSxX/lW5nDu7fgwxP2zVA1bJukXXjYF21XbBxv+17dbbJhxheKHgx
	 Bo9unzo3PpfoocQZ63K1rAKKFBz1zAe1gmAhdgy4aLzLsjXWCJC0zXz4JCjF0MstA2El+
	 8r0PDD4lFxIYnF8V8rURwWIwlVuJm8TI8lpKtarexwvKq+NV2zGXz4rcLqDE94xx4VF5z
	 6rYSgT7eEXhd0hDMxJbMqr18zlRgNBr36FquE7tz6f9CaO6PXceqbN9OZR3Frwv7QIF3M
	 5bYSUuY5rJtlt6xVqvCqzJPBZ4AwfzM6hPf3oA4zYLMbwZ9cEBFu7OP60lp4wfiCbxQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=ferryfair.com;
	dkim=pass header.d=ferryfair.com header.i=@ferryfair.com header.a=rsa-sha256 header.s=s1 header.b=RwQzBvHR;
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3r9rJq1;
	arc=fail smtp.remote-ip=103.227.96.30
Received: from ferryfair.com (ferryfair.com [103.227.96.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0931606A331;
	Tue, 15 Dec 2026 21:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0931606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ferryfair.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ferryfair.com header.i=@ferryfair.com header.a=rsa-sha256 header.s=s1 header.b=RwQzBvHR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3r9rJq1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ferryfair.com; s=s1; h=Sender:In-Reply-To:Content-Type:MIME-Version:
	List-Owner:List-Unsubscribe:List-Subscribe:List-Help:List-Post:List-Id:
	References:Message-ID:Subject:Cc:To:From:Date:Content-Transfer-Encoding:
	Reply-To:Resent-From:Resent-To:Resent-Cc:Resent-Message-ID:List-Archive;
	bh=Wot1fmR/JAkvtPditOsPDuXBGoInKehZuxEq7lGZI1E=; b=RwQzBvHRCETAjcR73ng0/JKKKF
	uZDp9vBQ6Aj2O9syldIo3UfSQ72X0w9q1pqcfXGNaFyaxYvRpJarv8GCiowdc69xAyE3YuKua1aTL
	A/DkVzuV+4Q8TzAI/25H1KHlat7uq0L3Wd2a1WviS84qiG+c0wCcLhyguNlVkTE+qvDDzpB5TwnMb
	6tgiTFq7XatwMRNZr6LoWd7/gkMuAcbycrfwnPEBK66Pc+8JR0H2EDQofqDfUoXrAFOTLQUS24ukG
	/soefSo3JVT80asZNlIclokFWfpQyXB/sZphVPlBkNfxHoVjbPVfR9mrygy2eAzIGhDTc9Ai3lwzO
	0THnZm2g==;
Received: from gowtham by ferryfair.com with local (Exim 4.98.2)
	(envelope-from <gowtham@ferryfair.com>)
	id 1xdZbc-000000001xw-0pEj;
	Wed, 16 Dec 2026 02:28:40 +0530
Received: from ferryfair.com
	by antix with LMTP
	id RNQwDgimIWttGwAAq9pByw
	(envelope-from <linux-pci+bounces-78481-gowtham=ferryfair.com@vger.kernel.org>)
	for <gowtham@ferryfair.com>; Wed, 16 Dec 2026 02:11:44 +0530
Received: from sea.lore.kernel.org ([172.234.253.10])
	by ferryfair.com with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <linux-pci+bounces-78481-gowtham=ferryfair.com@vger.kernel.org>)
	id 1xdZLD-000000001p9-2i6g
	for gowtham@ferryfair.com;
	Wed, 16 Dec 2026 02:11:44 +0530
Received: from smtp.subspace.kernel.org (conduit.subspace.kernel.org [100.77.114.92])
	by sea.lore.kernel.org (Postfix) with ESMTP id E606C25C45
	for <gowtham@ferryfair.com>; Tue, 15 Dec 2026 20:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=127.0.0.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367375;
	b=Hj+sxSajxpS1FYacyC1bolk0NdYER/a+gNsC4LMvZ84/RQOyZMgkn6Gq1A4UOPyM9o6Y
	 8suN8j9NdaUsRaoVd6OyojC/Y7685TGrBs0nm9M4JU8/fGBQf29wdVcrpeSEIOVhQ0LF/
	 gBGBOQ2vxJ6cyxuEZ/k4EbpRtgxa1Lt6iSCqkN/CKbowvXlY5OaMj8RJox1A9hPRhW5O5
	 hO8r7RBnLBDovvMdwhf1cdwTUIIuzlkLzRms2RHfdaCn7ASL17m3k49J+Ctd8BC099Uq7
	 tZmOpMYXmdifXKeumXaWwVCUhFm2kGAl+g7/4mHi24g03r5+gebApguZTM2f8fTVjuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367375;
	h=X-Original-To:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:X-Mailing-List:List-Id:List-Post:
	 List-Help:List-Subscribe:List-Unsubscribe:List-Owner:Precedence:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wot1fmR/JAkvtPditOsPDuXBGoInKehZuxEq7lGZI1E=;
	b=pSmthE76nNBvcpdXEDAoa9VXCNjGWVAJEAgdLI0CoZrRqlFhMlgDy7tdu0pyt6PCE9AV
	 xlKZx9OVhLAHpmdP4Fyl8UpyFJ2IZ5avP+9KixCj5EBPRbloOvJNtzTaDjtBnSl1PQ2YA
	 oqRtYTcRIDbmm/BT1eBngzrtJiHZxh5a4gVuSt2FV9VdLum/V2lli9nQ1jURrjgFjkOGb
	 P/NuuSbtFJ2Odxoqvj3D1z9p4iXldxy+E55Kp29nOtv/90vCUPMzOY8iWCQd/P6g0DFXq
	 nrKa38U0ImYe/NWqDkfPKyov9JXin8TL9O1FPAvIvninXG/D8PceYZmmw2+4FXBSCVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3r9rJq1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=127.0.0.1
Received: from localhost.localdomain (localhost [127.0.0.1])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FB41606A321;
	Tue, 15 Dec 2026 20:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367375;
	b=xFAhAhtN9k2vVgjsFw3/yQYvcyWa2AtigBd4dEgrAyD1ZC7xOGb3Dk4Iz/h1aujNmgkA
	 CpzP8KtBkwr4L/XAs8my3TPFZUc4Z51Jida5uAnMyV2uikAGlSq3JGXbX1UZQVtDrrww0
	 uXbNSDpCOJeSeqHbL/WlUT1Z1p3wGzPXmHy/oZCBohGcmWEuVT8Uy+AMox4iAqh6Uu2le
	 pTHYrB0Xf2O9K0D7j1aczONpqn88Hxcczh2zl1XTqHUiaeX6k7cGvRKPo/jpIdPuau93g
	 wH9d7YoPHz+B9JlWLC7RVTLX4dN9TYDZ+m3oyW0GNq3VWnjAKFBtAdX2T7CSfneIWnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367375;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wot1fmR/JAkvtPditOsPDuXBGoInKehZuxEq7lGZI1E=;
	b=SlCNRz85KjMz1lfTdmF+BAgtWA/gE0t6LLVE1VpTZ1mk5biVdBJMlxo6HZ3mMFaGZOVl
	 wS2QbvqDFBIlyKLP1pNnDtX7WsPw5cxns3nFeZCYZp9sFYZ3onHav8VlqvPpQwXZ/SIMe
	 HZAYDGiZPHA35GOKeH8sd8DMQmxvlkqaRmr9dqiv3Frs/Gfzzw1fiyZDsOHXTUGAj+ZxK
	 c29SD5v7jngYCmWipyGZQTJNU7apDsmxSQ6u5Gc/M0iP1CSsmqBegiefyEXVX9BeGKpmB
	 i8Samz9rkgTqhtaYC+ODDJgZmRINVm3+SsMBQfyKCvHknDoW7SL7DS9u6NId9M3MGLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3r9rJq1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE54606A31D;
	Tue, 15 Dec 2026 20:42:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2B041F00936;
	Tue, 15 Dec 2026 20:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367375;
	bh=Wot1fmR/JAkvtPditOsPDuXBGoInKehZuxEq7lGZI1E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X3r9rJq1AS6ggIt6STl26Ye1UesbbruV385vBvTkA5fHPwggtBAS+i2idT963V2bg
	 qEXdEfIAdhHCn00E7ZHL05SSc6R4zp+XmQwWUAjBjaWlkb+eROCTbSUg0A120DWxG8
	 1glT5s0QRffM+xzkKfPax3JVmywEkcm5/ebcEj+Kpnod47fAH58EpwethDISpdFikX
	 ktVemPOj6GeW9zze5RKN7rwo8iKIj5ZL3QQdBkCSBg2OgOIFnsr42dj2P9WbGHWnBJ
	 m31WG7/Im8laffufNYUQScz7LKT2lO4jNJ+CkWYiH64GUrPL0l4VohwZkSKThjRZJ+
	 B8fh2Vp45aZSA==
Date: Tue, 15 Dec 2026 14:42:53 -0600
From: Rob Herring <robh@kernel.org>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [TEST-SIEVE] kernel route check
Message-ID: <20261215204253.GA1340944-robh@kernel.org>
References: <20261204-pci-ep-generic-v1-0-30c0e44e170f@oss.qualcomm.com>
 <20261204-pci-ep-generic-v1-1-30c0e44e170f@oss.qualcomm.com>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-pci-ep-generic-v1-1-30c0e44e170f@oss.qualcomm.com>
Sender: ",,," <gowtham@ferryfair.com>
Message-ID: <20261215204253.WYRXSMCV9KNbvN37CXViR_LEI1Ybsq8b8pLRpsFINag@z>

On Fri, Dec 04, 2026 at 07:30:47PM +0530, Manivannan Sadhasivam wrote:
> Add a devicetree binding for PCI Endpoint Controllers that are initialised
> by firmware or provided by an emulation such as QEMU. These controllers
> need no clock, regulator or PHY as all resources are supposed to be
> initialised by the firmware. So the binding only describes the
> memory-mapped 'ctrl' region used to configure the Functions and the
> 'outbound' region used to communicate with the Root Complex.

I agree with Sashiko here.

If a device for QEMU is what you are after, then just make a QEMU 
endpoint device.

Rob

