Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394644;
	b=T5v1cxPbIrtkZEJ61R8m0Lk4bGaxYrGgs/fhQCHd7Odc401raJGNb51yF2Fgg4GTet1h
	 IkOZGQ1GdeJNaW4aoTMOz5Is7Issgh/9KwkimlC3BtJiVpMYlJALQ22eZfAfETlzoVu0g
	 zOSRhkdqq8mODFsqcu6WMZowrBVpcZbPr+NEObQyM944spO1muMykuwnKvwkti5uZquIP
	 wisAjVVhvXaevRpjeejUqNaLCoG+x+K+cEKL4IOpXqFwzT1WSf+Dxr8QDlua0/CUq8YJC
	 eb8I80l9lxJXIZm/AGfhKM6joc/ECY2LnUFvD7PE73fCXxoTTrC9w5xlOKfaKzQxv6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/JgUGQ/oWUKuHhyPdGAmGDUiLFKR8NeXq+dEgcqFNMg=;
	b=hyDFTt6qAbOnxoF8lSvllYhEtcN3ZFGTE30IEvX+3wCpJbsA6ElBYRp76k33N5TjHY2E
	 m5N/g/9mMz9MsF/0PAP5SWNyDY25BBkbg5NvSr8uMLFjBU2pnwsD96iXDThL1vty3LwlF
	 dpnMEqlpI9UmZ4U4LSJ1UP9Ovh2azV9UToqBnCy40eaweRvYaekOFUXkTNGRN083iO4KE
	 fabi1oIKqX02EO/qAlFBqhxPNrSn00c8VFNuvAGTAI9pGCMps9ADDKPyAk8NU404ptFDX
	 NpvctHCiImsbXCt+ZWbDPqxb+ETNGlRj4JQnCTBSEETiZfRQWpDmf73a0UyXCLrc5qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EigpP5wW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1C7606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 04:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EigpP5wW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C27AF1F01562;
	Wed, 16 Dec 2026 04:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797394643;
	bh=/JgUGQ/oWUKuHhyPdGAmGDUiLFKR8NeXq+dEgcqFNMg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EigpP5wWTS82vSirdEa6na1lDNUqyYBx5dEENt+/0hWh7eons2dfXNQdozfT+XFwa
	 yoE1NfqjJydL5ZbbJRxqhKQ6Uk7nVb/j1/ceDJO+wa+p0KH1AljVYuC6Nqqe88TrR2
	 oh8/eS/lD4zryVlAeZKB+5tZlpjSbmNjDOZHkRdhcE6Ud3pcyTXKNt+VUEEMdwS7ar
	 hIjEyKmjTzgQmlRX7BCEAEJaIIy0+QJp13Mf9EJ7inya33TAG5smmJexcUHMwHGO2c
	 ozx65pMX/LaLQXFEyYZmhMUNW0ZpwMYyddkV+dguLSVzm3qrEphQSWJAdpT92IDj2t
	 A2d1aR+PDTg3A==
Message-ID: <sashiko-outbox-272058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/DPC: Avoid NULL pointer dereference if Root Port
 has no subordinate bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216040921.1060098-2-rathodpriyank@google.com>
References: <20261216040921.1060098-2-rathodpriyank@google.com>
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
Date: Wed, 16 Dec 2026 04:17:23 +0000

> dpc_process_rp_pio_error() dereferences pdev->subordinate to determine
> whether the TLP log was captured in Flit mode.  A Root Port may have no
> subordinate bus, e.g. when bus number allocation failed during
> enumeration, in which case an RP PIO error dereferences a NULL pointer.
>=20
> - Treat the TLP log as non-Flit if there is no subordinate bus.
>=20
> Fixes: 7e077e6707b3 ("PCI/ERR: Handle TLP Log in Flit mode")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216040921.1060=
098-2-rathodpriyank@google.com?part=3D1
