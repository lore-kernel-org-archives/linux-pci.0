Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485516;
	b=IwXad0HCAxTFKIO7OadXgnLbVsgKQEqPVYSsieV4sP/rgq6aj3nlJ3P97TgDvw+tdcC4
	 61V4TKlowQbmXSeI0MKe38HKYAci5LhmZ5aiMIXZg7oDaNxA+3diDmqk4HRfumDb7BCs8
	 UUGviqxs5KaB8rrDdrREVchVE3C5bN27op9oVTGeKFfSvpx07jj4YYh6eo5DAxbxYwKXs
	 rDCqx92WkVUdSdUR8KnDnl7qTZEa7s+l6skpzAidx6vszuieXaiqD+6GBC88io+Dr180N
	 XFZ58q4v4fEqeGzBeCdawZVa8UnMvu8PN22kes3JA/bdugqihpJyIqdN3oaeH6FETqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ihD/bpDcf+j9Xw+q1lU7vJ3yhOpHkRr7pbfq8WyRQPA=;
	b=DHso6sWqu3S9lO4QNYaTzTKXo2R+8/PL0lGt0SDPY4Dd83ogZOJKzTjWg8H+mf0KpiNb
	 6L+OIEfHQziWpQgnwqDiTYhGCONgelgbGBPL/2Q2RdPeMetVJw38eOMAmd+b5WqtHDOhk
	 NFbKmVLC8jp3r4ozwz+JFaN5rFySMw6VZisbo1xBmCwcxfWNmVv+ZK3DgNwt6CirfzIEA
	 qICSMUvRsJLful57a202xxPisdulti99kRBIpT7wZNWNX8jL35lHzZAJy2GQY6XH2Sj96
	 sPIAiytQIiHRDiyXyMDph8GAnoAairfZthswlQ7nKql151+oiQyb+2dilj0VNQhpwdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlKMOsf3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE8E606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 05:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlKMOsf3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008C01F00936;
	Thu, 17 Dec 2026 05:31:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485516;
	bh=ihD/bpDcf+j9Xw+q1lU7vJ3yhOpHkRr7pbfq8WyRQPA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IlKMOsf3k4xsXnGjIHL2pF8ucz51vM01jwrdCH6daEmkzDvf7eTPtVRmoGTTuLbfA
	 A4xMgONVliFL8UpOQfdkbtqmzndh10gYp156qR9dB8GJzkw2P6zyMiSsFmR+5uooju
	 2MD5ZAbHZ3X5dHeoQwTvxAzHQI3j4Pm67/4LInz0ZDj1Ls/od2+QDNq165Z5F7fdhs
	 QgrbaT3fsr1zmnPFlzguTkEYssWdKdEppe4IA/v9KYz8smNtIM1CvZs7hxMBIOGf9g
	 aSsu5gTkxiJK59smg19ZEKI/NScxE7I0EanduDKgORqyWnzp7tTDHHqb92Hkd/NC1p
	 j8y3t7UFe6zGg==
Message-ID: <sashiko-outbox-274511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/DPC: Don't act on all-ones register reads when
 handling DPC events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217052303.3309095-2-rathodpriyank@google.com>
References: <20261217052303.3309095-2-rathodpriyank@google.com>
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
Date: Thu, 17 Dec 2026 05:31:55 +0000

> If a DPC-capable port becomes inaccessible, e.g. because the switch it
> belongs to was removed, config reads return ~0.  dpc_irq() filters out
> an all-ones DPC Status, but other paths act on such values:
>=20
> - dpc_process_error() decodes ~0 as a containment event with a reserved
>   Trigger Reason Extension (DPC Trigger Reason is also only valid while
>   DPC Trigger Status is Set; PCIe r7.0 sec 7.9.14.4).  Because it
>   returns void, both dpc_handler() and edr_handle_event() still fall
>   through to pcie_do_recovery() -> dpc_reset_link() on an inaccessible
>   port.
>=20
> - dpc_wait_rp_inactive() treats ~0 as DPC RP Busy and polls for 1000
>   msec.  dpc_reset_link() does not abort on an inaccessible port:
>   pcie_wait_for_link() does not abort on ~0, so
>   pci_bridge_wait_for_secondary_bus() either treats ~0 as link active
> [ ... ]
> Fixes: ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR) support=
")
> Fixes: a97396c6eb13 ("PCI: pciehp: Ignore Link Down/Up caused by DPC")
> Fixes: 2ae8fbbe1cd4 ("PCI/DPC: Ignore Surprise Down error on hot removal")
> Fixes: 641beba41043 ("PCI/DPC: Avoid access to non-existent AER capabilit=
y")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217052303.3309=
095-2-rathodpriyank@google.com?part=3D1
