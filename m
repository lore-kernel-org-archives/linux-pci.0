Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527992;
	b=05Q/xgt2buzM+qcgIW9ItLSPLdQH/zoolqd0UuuS2M8dFUarVryJkzIYePL2XAEv4/2W
	 Nft2nMYCtpjCw1nRS626R3pePyxEHoQ0xsvafF7tSkPjkg3jOpiknfLfwgsdlelC3p5+x
	 VsVj/drw9PArepFqdkHt3B4PCwKkjC6LB91Gt0I+Vk51AOz77bq/djmQI6TkkX7UyvVWE
	 waI5R3d0blx5tNjxz7iePNmsKnjGyXJbp58xpw6uOnxXhKfKvW4WMAXj/qMQGCdY142eD
	 TCmZUyOaMiutbq2Xoys+H/qYC80fg26OaguPoneafakaDlcUUSIB4obn2k8kqXDdNJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527992;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2y50nyJCumsWFMTewOrNPdkUgYovI9zNpqdvGQFYVK4=;
	b=EoeV1C0fx+HLCuFCDBPSwey9IlNJRBuj7Y9x/L3IvRorkS4MdB2VhMYw9fFOtG127IQD
	 FRF7GxmS7MoBFZBvkcuIKZQFzbtmqsBfuAtghOvaX2eej//5l/AvFUoMox8d76V17BM1C
	 laHhXnuWF2b8E35Ldrqcy7seYYpbVrTC4KAIWRT0+Gr+iwBOOAYmleA1VhCe9CgvKT588
	 Ewm/p7yrORd5NGtD4+9LKH5ufbALNYzpzhJ6h/Q1M6/g3L0J08LYFuKT+j2EkypYo1oKo
	 MJpLkNxXI+eWh38XvoGQ58L7UrqW3xX7vDXtJwxt3RdOapQIRlwooPMzAg19LpzR35g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n93dZ9j7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3F7606A32F
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 17:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n93dZ9j7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 001951F000DE;
	Thu, 17 Dec 2026 17:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527992;
	bh=2y50nyJCumsWFMTewOrNPdkUgYovI9zNpqdvGQFYVK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n93dZ9j7llhvOep9whqcZiasF/HwJBrP8k2irJJQt9TZhPuaAnRPKx5doO/NnmjFe
	 VsNl6J5VEd7DtpmIt5QWvcG9Zyoy/iMV0WiLiZbP7OVOGZZa0q9zpf6EumtIyhNrah
	 0jIdKv8SKt/G+YsWNW0CLRqcReI0X3+g+PqB7ahuA45ifoefyrqd5xq3UiuTq8Y31Y
	 l+tVrHoOUVRUsAwYPi66ljE6fEGxVPtzqQ+Xua/g0D52nkfhgFM8fYl8imwR3+r4Pe
	 UGAcaDQfv2aEMMo74YduiPqzwDU/UodObpmPxIa7kVqjpP+y32bUzLnhB5muI6aDDi
	 So34KLZ3lBe9Q==
Message-ID: <sashiko-outbox-275753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/IOV: Add error handlers to pci-pf-stub
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217170427.754875-2-rathodpriyank@google.com>
References: <20261217170427.754875-2-rathodpriyank@google.com>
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
Date: Thu, 17 Dec 2026 17:19:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI/IOV: pci_pf_stub_slot_reset() aborts recovery on
  Configuration RRS
--

commit 1910a9c3b86abd5c73c25c67ecee288ab1e55107
Author: Priyank Rathod <rathodpriyank@google.com>

PCI/IOV: Add error handlers to pci-pf-stub

This commit adds PCI error recovery handlers to pci-pf-stub and saves the
PF's PCI state during probe so AER, DPC, and EEH recovery can restore the
PF and its SR-IOV configuration.

> diff --git a/drivers/pci/pci-pf-stub.c b/drivers/pci/pci-pf-stub.c
> index da4db4928907e..a60ae8169178b 100644
> --- a/drivers/pci/pci-pf-stub.c
> +++ b/drivers/pci/pci-pf-stub.c
> @@ -27,15 +27,56 @@ MODULE_DEVICE_TABLE(pci, pci_pf_stub_whitelist);

[ ... ]

> +static pci_ers_result_t pci_pf_stub_slot_reset(struct pci_dev *dev)
> +{
> +	if (!pci_device_is_present(dev))
> +		return PCI_ERS_RESULT_DISCONNECT;

[Severity: Medium]
Can pci_device_is_present() falsely report a resetting PF as absent if the
device responds with Configuration Request Retry Status (RRS)?

After a port reset, pci_bridge_wait_for_secondary_bus() only waits for the
first device on the secondary bus, such as function 0 of a multi-function
endpoint.  A non-function-0 PF is not waited on, so it returns RRS if it
is still initializing when pci_pf_stub_slot_reset() runs.

Because pci_device_is_present() calls pci_bus_read_dev_vendor_id() with a
zero timeout, pci_bus_wait_rrs() immediately returns false on RRS.
Returning PCI_ERS_RESULT_DISCONNECT then makes pcie_do_recovery() abort
recovery for the PF, its VFs, and all sibling devices below the port.

Calling pci_bus_read_dev_vendor_id() with a non-zero RRS timeout or
checking pci_dev_is_disconnected() instead avoids disconnecting a PF that
is still initializing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217170427.7548=
75-2-rathodpriyank@google.com?part=3D1
