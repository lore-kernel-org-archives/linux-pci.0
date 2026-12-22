Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915742;
	b=xwwFTRAoy/6lmbCKdcoLQqmSQLbq8XeJ/JFr1XRpUAENNHRBtTpnuFRBK/kPqSdpMIns
	 tqsBpKfmgThXsEH4RylqmERyPXBMVkQpZINSB2pQWeoYcgBZLLGFONTL+gYTCkIZf1SId
	 2MGgH3LTHLFTAg+iGFj1UqzAy5QHEy81hSIyCnOtctAh/BkZaDZLZcl2NZR4g7h1QAcD3
	 AMbkbNNYBsZqqDo0ZM71rXsxPucOkuq2zpE2a1XASe3HMWVvfNo0gW9xBNMwFii4ru+A0
	 8wDToe002EENcBIrwx9npCm5OipnFeIkRUD9KyoZbtSCw3keQ15kR3APtvo79BmEEZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7NRugt8P+i2v0Awmt5b4G+9fIWE52TK8Ff0bcYGVXSE=;
	b=E9jVy+7vZsJ53YMRjWQMS+g/6R3mLQe3QWIqi20SkFslttYit2fnlPzEglgFmyIZQz3T
	 dJFEuy5HZNFaAv/ExaYbPY7omC4BWULtqOQwGqzw1T9YOEPIQkebK9ChooSTJ4fIyJ1Ng
	 7zx5PgVZieIiEhJYx0RDp8a8wza6B+ZELXlO8GXSYVYo8qnKK5CKkEA3JLafG2teLbBu3
	 FwU2rFQ8Yv6kw5Y2lVGCxa4sGiTXBzE42/a72f5J6vJOEAEzNhUTkH67P67V82wYt9fIq
	 jVlv5a4YNMwBQ66TyobZLdxjWABN1zu2P631TB70evXsq2oMRmrNozRCpUbx5ZQHR4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8uO6dst;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B17606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 05:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8uO6dst
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7791F000D9;
	Tue, 22 Dec 2026 05:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797915742;
	bh=7NRugt8P+i2v0Awmt5b4G+9fIWE52TK8Ff0bcYGVXSE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=N8uO6dst5hxNNZf0HvF1SUJ6YaH52yR40bSnn3BTf5GKnuAdASEVx1gCVNHB7hEgh
	 ybbKQ/LqiH8n8DG7dgVDNLlAMA1MMHHH6J3E/wQw+sFs9NSMbtWIBVj7hmhvuPnbHO
	 0SwBtY3Zn0diY4TvMGklbs1Tj7eG+EZ7bh3jkIKVnwpXKEG9xcTz9bQ39UNi7sFLsl
	 tA02seHhJUhZ3+nqrSMvNQ4kldfXZ+F/Dw0VppZmKn+wFUUiKdkxAI5mzbWiFiAcjk
	 VJgUvEEOVp7cR0XKB2Jh/7DfU9QEUmutoocg+zdbjJ8OWiyb+B+UVnWQceD/gdWlm+
	 qEHPAIlVO5X+w==
Message-ID: <sashiko-outbox-283773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] PCI/PM: Check for disconnect before platform
 power-up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <6acbbd42e2fcb4034ed57dd75bb0d889e465c360.1797914709.git.rathodpriyank@google.com>
References: <cover.1797914708.git.rathodpriyank@google.com>
 <6acbbd42e2fcb4034ed57dd75bb0d889e465c360.1797914709.git.rathodpriyank@google.com>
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
Date: Tue, 22 Dec 2026 05:02:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI/PM: Skipping platform power-up leaves pciehp ACPI
  companion in D3cold
--

commit 15335612a0489f3087e724221755b674a41a0699
Author: Priyank Rathod <rathodpriyank@google.com>

PCI/PM: Check for disconnect before platform power-up

This commit moves the pci_dev_is_disconnected() check in pci_power_up()
above platform_pci_set_power_state() and the !dev->pm_cap early return.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 0960ae1a7e47f..e063fc88872e0 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -1311,6 +1311,11 @@ int pci_power_up(struct pci_dev *dev)
>  	u16 pmcsr;
>  	int ret;
> =20
> +	if (pci_dev_is_disconnected(dev)) {
> +		dev->current_state =3D PCI_D3cold;
> +		return -EIO;
> +	}
> +
>  	/*
>  	 * When setting power state to D0, platform_pci_set_power_state()
>  	 * ensures main power is on.  If it puts the device in D0, it also

[Severity: Medium]
Can skipping platform_pci_set_power_state() here leave a pciehp slot's
persistent ACPI companion stuck in ACPI_STATE_D3_COLD?

When a bound PCIe endpoint with a power-manageable ACPI companion (without
_EJ0) is surprise-removed while in D3cold, pciehp_unconfigure_device() marks
it disconnected before pci_device_remove() -> pm_runtime_get_sync() ->
pci_power_up() runs.

Previously, pci_power_up() still called platform_pci_set_power_state(dev,
PCI_D0) to return the companion to ACPI_STATE_D0 before device destruction,
whereas pci_acpi_cleanup() leaves its power state unchanged.

When a new device is later hot-added, board_added() only toggles native PCIe
Slot Control power via pciehp_power_on_slot() and never powers up child ACPI
companions.  With the companion's power resources still off, link training =
or
pci_scan_slot() fails before pci_pm_init() can run, breaking hot-add.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797914708.gi=
t.rathodpriyank@google.com?part=3D4
