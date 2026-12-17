Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485488;
	b=ZzaFn6P/uCCSL4Ik5RESSf0c825er+ljs1/X1oZSxFyUKGRPEh7jG3P4CsX4Px0DT62I
	 nJ/Me8eGoIwhPPjfRfmTfuV9vFEw2RXQ638d30WvwzXyYj93xYECPVwh+9RVbgXETZMaA
	 DN9nKELz0xDcuiAIJoJSoRjqB4Mrw9wBZl5T264MZkW8i3s0G8dPNUM/DhbzUgfElP5y0
	 3e8iv71xcShJVKp3Zquzz8HlE/bjeQ4tzqwLIco4tx/k1gi2O+RNUbBYm0MJ7ltrjL56H
	 I32y+SmwBkkKUgnAW1RO1TlHF8SXhSt/EzSIUjcrJVF1mvixnzcxyEvqetHBEAwFczQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485488;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2Juctfe3RBpsn9J+tLGRo/Wk+FNRa67vkFyRbEY9sB4=;
	b=TssClt4HPjaTOf2QTgkX0xC6dNXOQ7c0yJM60vJhWVDzCZ34KiUEB1EryLmwDrG4n2Sj
	 /NZ16wyXrTp0v+XX/XEVUwu+vvUdqquAwl3ai2fAI9VTL2J3GiN8NX8dVOTQImAoj24K2
	 XwsoUh2DyeZeIELJqpJHHXuXEth0xVkDcdhsI8/E5nyGx5fty1+m+FUAI+iB4Zd0Z2eRu
	 pvrJE5LFlALm5vEvfR+nPQZTw2K7SdA2oKGOWqztd9Sava3YzToTBKr6p1Orlf8UlqPie
	 MfSi98SSMFhQmv545acDi6Y2gra9N/D4tN4VlDJrpK5rp/I873BdBt4tvU6Ig59pd2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsZGa7sG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57F5606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 05:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsZGa7sG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CA861F01568;
	Thu, 17 Dec 2026 05:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485488;
	bh=2Juctfe3RBpsn9J+tLGRo/Wk+FNRa67vkFyRbEY9sB4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hsZGa7sGwwhp1pDlNg/E1meNH+fNzi6gzil8AHT7K1F2d7x0yU1KRMPpI9GoMKlVr
	 Jy9WO7QeCG5Akp2CB+VHl4/Yj1BeiEQK5pxCS7tSraPtUfd0p7hO13qcjKuVhUL4GR
	 c2Uwp2AeQeZFVuGaEHrXUiruwQMLHGCTnc/t2ANNCBvKadK58wpkIU018SlYqKctt8
	 Fj/Pe7Uzl0IMkH1o0juT90HphRy6zdRd18OOiAugxOgwIM4tEyK8e8aYEE7Klk8dcO
	 e0SfvCbkAnPt/pmB91BtRiOJqBTZVMBMqiC1kNlAJCmSl09N6G3nHq5zWhfAWxhYzK
	 yxjdOVUa3rJRw==
Message-ID: <sashiko-outbox-274509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/DPC: Leave port in DPC if link does not go down
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217052347.3310313-2-rathodpriyank@google.com>
References: <20261217052347.3310313-2-rathodpriyank@google.com>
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
Date: Thu, 17 Dec 2026 05:31:27 +0000

> PCIe r7.0 sec 6.2.11 requires software to leave a Downstream Port in
> DPC until the Data Link Layer Link Active bit reads 0b; otherwise, the
> result is undefined.
>=20
> dpc_reset_link() only logs a message if the link is still active after
> 1000 msec and then clears DPC Trigger Status anyway, releasing the port
> from DPC in violation of the spec.
>=20
> - Fail recovery with PCI_ERS_RESULT_DISCONNECT and leave DPC Trigger
>   Status set if the link does not go down, as is already done if the
>   Root Port stays busy and in dpc_handle_surprise_removal().
> - Log the timeout at KERN_ERR since recovery fails.
>=20
> Ports that don't support Data Link Layer Link Active reporting are
> unaffected, since pcie_wait_for_link() always succeeds for them.
>=20
> As with any failed reset in pcie_do_recovery(), recovery aborts via
> report_perm_failure_detected(), notifying drivers with
> pci_channel_io_perm_failure and emitting PCI_ERS_RESULT_DISCONNECT
> uevents without calling slot_reset() or resume().  The kernel does not
> clear DPC Trigger Status later on, so the Port remains in DPC until
> reboot or until DPC Trigger Status is cleared manually, e.g. by writing
> 1b to it with setpci once Data Link Layer Link Active reads 0b.
>=20
> Fixes: 26e515713342 ("PCI: Add Downstream Port Containment driver")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217052347.3310=
313-2-rathodpriyank@google.com?part=3D1
