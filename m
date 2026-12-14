Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259205;
	b=3hVstVD/sOls90+jU1VklH+Cjxu5pdDJ2ixcJGSHIS2a+3JmW4qz/KeqSxtMEFBX9KgD
	 EEs22wBXsz4AzWiEXOr8PFseJupstoysPXN+av6EfiWXAk3NSkHST9eWMGQfQJNkOa2mw
	 evdXS17/ILmkKaZc2F7np1SeOZwJAriCPMviFBbH7gc6WtyFXYe2uTP72812e9/6HQP3p
	 mkL4DnDFIFzNVSWV9cxUnfDUUqZ40G3mTIkvZ/LVM1GaPOqbfaoQIHrPDLN/9r1Wos0U+
	 1O1drhy7WOX/Ugv4B7xwjAvrs0wLpBHVNPPu4sKYqsR7Muog0T+m+ez//i7gpUiGuyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259205;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T/b8mn3IzZxehebDbgg2qN3GuFMFYR2ekHZky1RVeBI=;
	b=Sx/b9G2ns0h/a/XEK6cQiWi5NpLSGBbb3+eyMGQBJtbJXUftNIcuVdhvUfGuPUXTUYl/
	 19TMXMWKHBhJnUvK7/uwYBA7Sxo1cHVqRtYw4LN/zn490y47CzsFxTwBbk/0RWgYabnLH
	 Wrp8Cva3F1zTKLn85AfO8VF10GMDOZJXdPypJpaKxLRGHVgSysCzC6emaJcLTGe5Ftytg
	 qv0alh3HRUDbHA6M5zd4q982wcGShFBlNvR/qMWBuV6Iz5Z5/6bIRkEEWrnC170SFu0a8
	 23W+iRGWz6SFEvBScXlutDOfG0C2uOMCFQsVMOnabhzCLuEr8kyCCzi2V8z+qpoKrNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkFi8Ycn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD83606A6B5
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 14:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkFi8Ycn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075381F01563;
	Mon, 14 Dec 2026 14:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259205;
	bh=T/b8mn3IzZxehebDbgg2qN3GuFMFYR2ekHZky1RVeBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UkFi8YcnErfxf42NAD67fMo+JAD3GTseo4u19iP8iq3RVFvIIRc8ZD1YBivEhUJwH
	 pCVw0h77sfqqdCiJ/VWaS7nPgCHXSPsoGMzde3sRuZ0m8oDMymiXdbpFDDwYCWDFw8
	 3ZhMvxAzaUudXO9PpqKJctrg/ALqfPF4KzBFG8XEY5g3Hmp+yauKniGl76MBFojFW4
	 TWkNVxpxpFjVD9ScC0eZlrT0ZYvRdjQRwjPE4e1jTsVHE5+xt6TQS+WtAvD7DX2O1u
	 NaqUdT3Nco9A0b8repTTuvVLXp8kjOG4bKD+Qj3L/363bubmagfmiR17VWQWgpNEbY
	 /ehHsmplX3GJg==
Message-ID: <sashiko-outbox-268732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI: Skip MPS/MRRS bus walk for PCIE_BUS_TUNE_OFF
 mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Feng Tang" <feng.tang@linux.alibaba.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261214143648.21741-1-feng.tang@linux.alibaba.com>
References: <20261214143648.21741-1-feng.tang@linux.alibaba.com>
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
Date: Mon, 14 Dec 2026 14:40:04 +0000

> When pcie_bus_config is PCIE_BUS_TUNE_OFF, pcie_bus_configure_settings()
> still walks the bus and calls pcie_bus_configure_set() on every device,
> but each callback immediately returns 0 without configuring anything.
>=20
> As TUNE_OFF doesn't touch MPS at all, and pcie_bus_configure_set() is
> only called by pcie_bus_configure_settings(), make it bail out early
> in pcie_bus_configure_settings(), skipping the unnecessary bus walk.
>=20
> As commit 0fda29334ade ("PCI: Configure Root Port MPS after scanning its
> hierarchy") handles DEFAULT mode inside pcie_bus_configure_settings()
> already, remove the check for it too.
>=20
> No functional change.
>=20
> Signed-off-by: Feng Tang <feng.tang@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214143648.2174=
1-1-feng.tang@linux.alibaba.com?part=3D1
