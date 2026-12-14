Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278194;
	b=4zk/hnAsb6qrsdVFCZBrG6Wnfp5OeobrbtY5ox3aArzQP7PvmzSp4Y3mXyCNmZ1OOREJ
	 mphZtAXsYmrfr9zPzs/NPiDr/dCFK+IDkpHTsxpuUUYCanvpf8w6z2TydqfPsgxu04c+K
	 YxH2RG7pHorBCceLjP4huTA41Jz5PSu0arlWGByzJ8oCxhmd2C7iIdO32aeWEUepcQQ7w
	 98hLNdTHDnlr1vfCqkcUi6lZl3sIjELx8f4zr6xOli1e/MdU9u4ZWwh8xDFVJvLIf+pz/
	 W0Spy2jVxnRbQOmVPH64RjP5CuVogpgw7U2RoawzDktufbmg0MJ5kU8BLNHOkLY7CUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xToS9j1gXAEwHGnAu7kr7bX80y2w6YeTQEgdk7hx6EA=;
	b=WCsjbIvfQY2MmMn0CMrHkp6U3jMr2gDwmVrv9mlTgfi/HZxRwxzMBpc6aa8oncopFL9W
	 SMg8TMunbAHB3LnPtn1X5ysw58bpWsexU05ew+4l6HouAb2gbhBq9eYLE/h+v2SabRhnT
	 qeHnjneW6Kh7pWx/FwO+xDR4DPUofxZRaDiMr1IFrPGlgh7ANdjWrIJylFNMBM6xwCFjK
	 l3f06C7LWY42HzBYATcJ8fmt4S1bMMwFEJWJRFzGCJSzwD6qe+/Jb0U6H1FVTIMMCYWW9
	 1yFD0aIbk5bGKqv7yteH9EyPR27FrksrPDG1wMYoArPQ6OeyCtmlgTnS1lXzXITcoIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEtEcWin;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58262606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 19:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEtEcWin
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0874D1F00936;
	Mon, 14 Dec 2026 19:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278194;
	bh=xToS9j1gXAEwHGnAu7kr7bX80y2w6YeTQEgdk7hx6EA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HEtEcWineXiNXvJPv7yisPc9vZqVx4kJr4OOQ5fW/a3yOfcZY1R2yR4ED+vjEMRko
	 S/YtS/BEJ/3TmT2uV2Y7dvL3dn100q0L55TjnOrMqcjQoZmP3PpvKThFVFVBWQL1UF
	 E8bpc9oI46/wZrVCVbh7lWna9A/idlyR5Lw7UPc/cXs7cF6YiZfnTLwOOdIRuN/8uf
	 6XeyYwP3NAxm/or8Ajkh5Z4qoZ2DpeEbvM3xod7ixWpWb6rE2/slKY3c3PfSz0ZLAi
	 H8w99fX2GOR309ZUZq0uD0JBT/agRExoTkBOLXy+mnvXHcS2LAwF9ADyILT0qDAWS6
	 iNaP3eo+lLQ9Q==
Message-ID: <sashiko-outbox-269392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/18] selftests/liveupdate: pci: Check PCI config
 writes with QEMU tracing
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261214182938.3188494-13-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-13-dmatlack@google.com>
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
Date: Mon, 14 Dec 2026 19:56:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/liveupdate: write_marker() writes host-endian u32 to
  PCI config space
--

commit 8a8e6010275c54d878e74c13012381ff053b4de0
Author: David Matlack <dmatlack@google.com>

selftests/liveupdate: pci: Check PCI config writes with QEMU tracing

This commit enables QEMU pci_cfg_write tracing for the PCI live update
selftests and adds check_cfg_trace.py to verify that no config writes
disrupt preserved devices between stage 1 and stage 2.  It also updates
luo_pci_test to print a device manifest and write phase markers to a
pci-testdev device.

> diff --git a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c b/tool=
s/testing/selftests/liveupdate/pci/luo_pci_test.c
> index d76174968570a..acbc8b3ba8164 100644
> --- a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
> +++ b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c

[ ... ]

> @@ -193,6 +208,26 @@ static void load_module(void)
>  	close(fd);
>  }
> =20
> +static void write_marker(uint32_t value)
> +{
> +	char path[64];
> +	int fd;
> +
> +	if (!opt_marker[0])
> +		return;
> +
> +	snprintf(path, sizeof(path), "/sys/bus/pci/devices/%.*s/config", BDF_LE=
N, opt_marker);
> +	fd =3D open(path, O_WRONLY);
> +	if (fd < 0)
> +		fail_exit("open %s", path);
> +
> +	if (lseek(fd, MARKER_OFFSET, SEEK_SET) !=3D MARKER_OFFSET ||
> +	    write(fd, &value, sizeof(value)) !=3D sizeof(value))
> +		fail_exit("write marker 0x%x to %s", value, path);
> +
> +	close(fd);
> +}

[Severity: Low]
Should write_marker() encode value in little-endian byte order instead of
writing &value in host endianness?

pci_write_config() in drivers/pci/pci-sysfs.c always decodes sysfs config
writes as little-endian, matching cfg16() and cfg32() in this file.  On a
big-endian guest, writing host-endian bytes sends byte-swapped marker
values to QEMU, causing check_cfg_trace.py to miss the phase markers and
fail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182938.3188=
494-1-dmatlack@google.com?part=3D12
