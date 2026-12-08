Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746543;
	b=F5UyPhmoQp9wRHmo/8zhwzQQ3uvhsdiE7nb1Ww7+xeJo5DcEFt0O6ogEl8mdrtCrZAlt
	 28Q/YiO9dn8nYr2b/oXJV4vuLIEHJSzuMcsaD60nwaifTeioZK0IT5sL+pqZKZhX6f94y
	 R8gh+ZcTd+k/MpLkM9bLFpvoS4iC+zAhbU9YFHpBAy8EKMQf0ChA7fM8oFdstWcsz1HVv
	 pbxglVvGjZ/NumLo/qHCo5UJgzFRDUrd+35/9/Z0q1ou4g1Vje6e4VuUgHNf7zFU2pfCA
	 Hsc6kAL8oVVUqyfyUTy4rnvqPT5x0gw0B6FtB2EUIvsoauqICAoTOofSmgWkPJVgKnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746543;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rTywi3FaI1DxcNxZ6Jg9euH4I1UNZWjSWKTV0E85V3Q=;
	b=3qOaTHbAqUMikJw0qMRuRx+9Taf17g7Su6TAPkm9F+0sbEz8qLsgf2FNlkP4MH4EEddt
	 BmQ2qw8Eo5IxyALSwOCNxgbUE3ZcKFN5nMSIgXR2DwxZaqZmUdhhhD/gwlirU0/Z2oPS3
	 4nzyxOSzjg0acc3oX3PXVaffiw0hxza+6bCZAXCqGoeS3kEAO6LzM+nbLZ7/K2pNU2eVm
	 Fxx6l+huoSKqsmPteevXuUg8Iv+WsVpmeNu4mynHjB82kIb3tkjL2NmbYIeSg+eKYZKD6
	 4COC0xvGZ97GzJBBMQa7rAiZLXfZHrntlSHuhdZefo+B9cEEYmjQX2R1cxM0HeF9+qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=YRolhFdJ;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38ABE606A31D;
	Tue,  8 Dec 2026 16:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38ABE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=YRolhFdJ
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id E928C40E0279;
	Tue,  8 Dec 2026 16:15:40 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 1-1uI1Ijcgex; Tue,  8 Dec 2026 16:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796746537; bh=rTywi3FaI1DxcNxZ6Jg9euH4I1UNZWjSWKTV0E85V3Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=YRolhFdJ4XEu3z61d3yUK+Hhp4W+hQJAVgf1TwdHOhfO+GIYggGsPj3vN3LpyrLfJ
	 b1SQ0sQW8nH8j6aUa3lDFBLlpHnrRa9FcNqn1Mx9JknSUzh12M9+/EyyLsyS7sMjo3
	 LHh+H5uV+3tQRKLyE8pWyRyA7jFOHssZ/fHwF0+8QUqrJOOvDqx+T2nUIStB4v8xw5
	 rGwxc6CJZnuN9S7PD3xB6NDzoeVVIeVySnKMOT7sBR6gF/L5q0vRJsobLAPF5LfszW
	 KMMpj7J4BLhLpaC0CqmpnyJbAvbxSR9X9oeOfsnOdePeSPpdMjoGt4exliKZiGQHV/
	 gyOQB/opqU2ESYPIzti9jxnUT4YsrfbiBLcJtYY4WskTOkf2Xr6dfnmwN2S5zZykSx
	 ifk/Ugdb08Kq5ra+hzLPdPwUfXe0iU7w3FJgSGURDnmLhfhbthemZoP/osT8I3N1BC
	 9jQTHojgTyxaYKL5zCS1t4PFolAXcliRaIfmpxg0OclOhmMBd+rjhyHeNokR4ohXiG
	 lJzizRkLa1SvkPEXAj9HCp/dkmQA/0zyEBwvgDaod0xUShER9I0SAW9hh3ey67kXca
	 0ML70KJci3oQB9RRlQ5CEWHmL9fFtwkEkrXXXToigdKd0PyZc+kfmJtx7jfeKLFDZU
	 gzmI1WnQWmugWgnW6KXy4oAM=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 4558840E0244;
	Tue,  8 Dec 2026 16:15:27 +0000 (UTC)
Date: Tue, 8 Dec 2026 08:15:24 -0800
From: Borislav Petkov <bp@alien8.de>
To: Yang Siyuan <hsyysy@163.com>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
	x86@kernel.org, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 00/13] x86/PCI: Keep ECAM out of the MMIO allocator
Message-ID: <20261208161524.GBaxgtHGmgGoVirHKy@fat_crate.local>
References: <20261208153307.3326815-1-hsyysy@163.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208153307.3326815-1-hsyysy@163.com>

On Tue, Dec 08, 2026 at 11:32:57PM +0800, Yang Siyuan wrote:
> pci_assign_unassigned_resources() can assign device MMIO inside the ECAM

v3 and v4 in one day?!?

Please stop spamming!

From: Documentation/process/submitting-patches.rst

Don't get discouraged - or impatient
------------------------------------

After you have submitted your change, be patient and wait.  Reviewers are
busy people and may not get to your patch right away.

Once upon a time, patches used to disappear into the void without comment,
but the development process works more smoothly than that now.  You should
receive comments within a week or so; if that does not happen, make sure
that you have sent your patches to the right place.  Wait for a minimum of
						     ^^^^^^^^^^^^^^^^^^^^^

one week before resubmitting or pinging reviewers - possibly longer during
^^^^^^^^

busy times like merge windows.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
