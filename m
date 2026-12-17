Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467199;
	b=x5oEbCS49HUXGTbiBJilCBSK10584PwQkdz1PNE8HiKvOym2zRSMLEg67xvI3HrdaekI
	 qRaazL5eqZuY5ehz/V2CLSQDcU0FBF68PKDJKLILoag0I5mU09YTnPStHZxo961yVIOjN
	 cQJGD8Ph9mXCdpYEFD8uwAS6mrAWkkQQ8Yexe6HqToTeBFhNwv2RWoPlgrHtT24PhYKqo
	 vMPmpoOxs3JUGBr8ZOZaqB6zIr/RzE0N5uv8+tCKpIx7jFFK4IxT4IBuTvog8O124Lz8A
	 AiGqHOjcSpmVUnZNlPNxz+L5Ibc7rj1UokDgyzvzElM0moBG4AgGA7iIxT2jf0sNiAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467199;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QdV/pmQH/r8ICNiOYmVAXxRVG79OPKSpXerfdLvD4vg=;
	b=TL0Yqk0ypyA4gejxKM2VDcaoWcRAYVN/lgDpV/cN2++cxHn4wJQYbukbZkvT3+vnpQfD
	 GS+/qnH/n0+2xiMOe7kC6C1HxNnDCyaornzvYoLCK81Rd4NvNh+8VBNx+a+vY8XYgg2Ap
	 v/1+CIpIba1PN6YsuQP5tPuKsxsv4w/C+hqtoNdJTQTInu0PgUwZ++dPlID7WRNSFecfk
	 ToQhlpS4+1VFlot7ecYX+yk1z2JLPPN4JAvQLS3x0JLOuE3rWNICS0RV93kDP6KK7iwyT
	 9tKEB01yzpVPGL/DXzu0ACwCW0HG3zr46Aup6DjhuhPyrjXDHYJhSQT4ykztEG+df8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYKBGP8k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D983F606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 00:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYKBGP8k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F38A1F00936;
	Thu, 17 Dec 2026 00:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467199;
	bh=QdV/pmQH/r8ICNiOYmVAXxRVG79OPKSpXerfdLvD4vg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cYKBGP8kLX2wWf8oyQBAkz0p1tyyOYwMu+qizv2Ka3NTBytB9mLthnmc4tK9TgBhB
	 aabKmfoqt5wZ9OxM1/y/E0X/eHl1QZNGhguugnLDxDWW4yw53V/VaE84LdFQ4NqvsG
	 n8xiebYz0W5c/YOXwLoV3tdCFfANoDNlKK2XDBDrA7w4OoSYFMvW25w4EIfzvPw+im
	 O//BByigME38AEcf4PD0+FScUKKOnCIR0A5m+hbtTB6FYf1DklPWelGMBlsGVoqIxE
	 uxhvjGIdgP3IqamRSUeHZtOhh5BZ600lV4XRaDEJu0tZ8pUUTuNYijylGKdNGeHjyH
	 9JBbeughfAdvg==
Message-ID: <sashiko-outbox-274251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI/DPC: Avoid NULL pointer dereference if Root Port
 has no subordinate bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217001759.1638165-2-rathodpriyank@google.com>
References: <20261217001759.1638165-2-rathodpriyank@google.com>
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
Date: Thu, 17 Dec 2026 00:26:39 +0000

> dpc_process_rp_pio_error() dereferences pdev->subordinate to determine
> whether the TLP log was captured in Flit mode.  A Root Port may have no
> subordinate bus, e.g. when bus number allocation failed during
> enumeration, in which case an RP PIO error dereferences a NULL pointer.
>=20
> - Skip reading and printing the RP PIO TLP log when pdev->subordinate is
>   NULL, while still logging the RP PIO ImpSpec Log and clearing
>   PCI_EXP_DPC_RP_PIO_STATUS.
>=20
> Fixes: 7e077e6707b3 ("PCI/ERR: Handle TLP Log in Flit mode")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217001759.1638=
165-2-rathodpriyank@google.com?part=3D1
