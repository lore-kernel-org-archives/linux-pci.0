Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745939;
	b=E/ouNrF4/3Ll81VbijxKzANSn2ytNi8aceXvKRiRlHedB4sdFF+GCm+PDagEvwjWUIIi
	 SaKeGsu4cEO0nb9k8FtolQoGLLSX7SfWONqaATbmm4waM2mw7O4vTmL4I+9086cLO3rcG
	 r0lH0zq/IQ6/PdD8boC3q8oeZmIXKgpQNOK4o9gJ2uRl95Zxk5gqCuOnyFXvl2zzSrjvf
	 MVtHnFK7HlngBtWR8kRbomu+sTyeSSvBsYQS3IWcSBKyQt+cGtPOC57iDSAWm9X5vMs8O
	 6CjJaqgB9eTeuuJBDfGXug/v08T+cV3R0rsXVv/uPURz65R5WMyLsWH5OG79ZqCTFyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B+ZydkREVCWvTwjng1KLis9n+NEBFUWdAEKQDnOop6c=;
	b=tJI7N+URKFCvxZm5NGAtmqdkyeOB+TzdNl5hRWUqAJJfti0a26JX3ynl3zabWSt1y//u
	 FQzGtSshKTWLKjWMs7d/Q3nVF67UGyVUgfwYlj5N0EbxuFEjvedxdjH0j4MEEkx88h3dC
	 eTaAVaYlnP2C1+wf9ihZvSyTcFT8qv1gvjCZASa89tlGOruntkiueBHcXFPU7RjHZ8ahQ
	 AtU/LoMUH7Pw0qp8QjPFkCbQQTzhlWzUqqWJacc7sBC86ksAEMYdcn9nlJLBrWPH+EFss
	 yxcfNO8ZNgBbM717qHCx4/gCzJY18REq6u21XSkCLLDc+ACDuTqSZnMmhHLj01nAFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgU7jjBq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABCA606A31F
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 19:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgU7jjBq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAF411F000C4;
	Thu, 31 Dec 2026 19:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745938;
	bh=B+ZydkREVCWvTwjng1KLis9n+NEBFUWdAEKQDnOop6c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CgU7jjBq2tOOErgccxanVIIn5RfVepPCH3+cUUVjwdwKnY+82jAN/xUbfdI6CQA3a
	 mcQWdrTOqEFmERlk6ylE5buSdr7sT+9NFpjieo8jRdcK709JQ5JXTBQ+FkJDmSXeHA
	 bdBHnAZur+WzJ2Wma88nNKafroJJTMtv8qqG0MiwXR1uq9u4natfNxtOqG91rNZbSR
	 T68Epk7BOxRytQvi/SPa8nMlj/pDHyYMTtOopGsgBPRLhxqV/qFtA8KZuMPNFY+u/N
	 rJJx0O2LFqD4oo61FV+4rbO7/1MqJku/92OCBepngUXo1Inx4ia3plal1onA0lu4rk
	 a4A1N8bVchBGA==
Message-ID: <sashiko-outbox-294181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/AER: Expose AER mask and severity registers in
 sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261231191901.396714-2-rathodpriyank@google.com>
References: <20261231191901.396714-2-rathodpriyank@google.com>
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
Date: Thu, 31 Dec 2026 19:38:58 +0000

> The AER Uncorrectable Error Mask, Uncorrectable Error Severity, and
> Correctable Error Mask registers (PCIe r7.0, sec 7.8.4.3, 7.8.4.4, 7.8.4.=
6)
> can currently only be inspected with setpci.
>=20
> Add admin-only read-only uncorrectable_mask, uncorrectable_severity, and
> correctable_mask attributes to /sys/bus/pci/devices/<dev>/aer/ for devices
> with an AER Capability, along with their ABI documentation.  Reads follow
> existing PCI config sysfs readers using pci_config_pm_runtime_get() and
> pci_user_read_config_dword(), failing with -EACCES in D3cold and -ENODEV
> after a surprise removal.
>=20
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231191901.3967=
14-2-rathodpriyank@google.com?part=3D1
