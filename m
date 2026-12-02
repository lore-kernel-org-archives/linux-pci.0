Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172282;
	b=MmyCNHpcUF12lQYfGPHFHIRzuQaGtckoceIAHdacfzcQKHJQdSnsEXqfqV0Ch+Suwf7n
	 D0kUOIiJ13+TXK8BUJ6Y6W3gISssDVRe7sGiIuhvrWj8CrXZklF+gFeayiQ6fbXAHbBXJ
	 sqe6FYqwfB3QwDvggvX3ndsQob/AqQICot4CEKEP+YpdroTiZ2wiPsEqRxgEHwP+vt2xF
	 Oe+phQkqhHi6kRE7TYX0WaVuSJH4pI39LOsGON1xzsOUcXeik4eCNdcyoFIrNBzeOHgRs
	 rpV8hydIOPDz2PCPZd15WxXNiP2gVHzEPs1dieKKje3iXi59wKIYiyBg8UAoQ+rdgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172282;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=l/M3cEOSL+lFwxwXDBtorGxa9uFpJLMRZw1ns3tLnAk=;
	b=xCtc4/PEyGa1OKGyAA68izJXVJeadmdr8Ed2qX06JYybHVjsPXIx8WX4WpA7AsXja7FB
	 5WkvW627Ad8+4DUYtSYX0aiyA45rqdy5OvEK7HAPeFhYElEugrKSSorUaCcgD/oOqOiLR
	 KKyHhQ8t/ClkAcEvZBJ0lEbtwHOoNT42vhpsEJLyO+4bdrZhGNAMEAu6hCBaFxdDCK2LI
	 QoY3nULLEqCt46eK2P6CRe7semTpQ0Y6WBUevpPlzpiVQWkKSXlRRt2EmuFuxdT8Hukpp
	 Uh1Lj/nBZmHr9z1OBgXx+pgpKol3sy6uLqTosMBPgBjFsHZXx2t+LxordoI4BCCNp3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STqibUfu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEC0606A31A
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 00:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STqibUfu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 599441F000C1;
	Wed,  2 Dec 2026 00:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796172282;
	bh=l/M3cEOSL+lFwxwXDBtorGxa9uFpJLMRZw1ns3tLnAk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=STqibUful57wlOolHZC7sj4Hy7CNUW9A5+e3YJaUZEC7jDnqLWRyV6YFJ/fehJdyS
	 m/GWsBZ11IiCchsF+rKQhF/kmIy3FUzqgHT3Vt7uc7GhekEceWS05F2kgoxGSI+nDm
	 M1t5WK3goQzXVJ6HVEHNK2z/u1783F7AZYtOonimY9KvrwFglHzI0ex5f0/iRX9zxV
	 nRUe3nE03gqG2l95rRRlpgo4sGypvZYY7mZwTFOz0RB0ard4joukd999ToHAjCCatq
	 gQqajGdsRqdZu29GGHhPQ8sf9KLOBBI/G+7fLQDCHQvR7uwdJRDmL5l9wpMmWspAl0
	 c008/BlMkTyQg==
Message-ID: <sashiko-outbox-244523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, kexec@lists.infradead.org, linux-pci@vger.kernel.org
Cc: "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>, "Jacob
 Pan" <jacob.pan@linux.microsoft.com>, "Jason Gunthorpe" <jgg@nvidia.com>, "Josh
 Hilke" <jrhilke@google.com>, "Lukas Wunner" <lukas@wunner.de>, "Mike
 Rapoport" <rppt@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Parav
 Pandit" <parav@nvidia.com>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Paul
 Walmsley" <pjw@kernel.org>, "Pranjal Shrivastava" <praan@google.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Samiullah Khawaja" <skhawaja@google.com>, "Shuah
 Khan" <shuah@kernel.org>, "Vipin Sharma" <vipinsh@google.com>
In-Reply-To: <20261202003955.3607156-3-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-3-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 00:44:41 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/liveupdate: missing Fixes trailer for cleanup()
  KSFT_SKIP fix
--

commit 8b3910582f94959e85b9a8eb97ef2dfb6fa3b7a8
Author: David Matlack <dmatlack@google.com>

> selftests/liveupdate: Exit with KSFT_SKIP when vmtest.sh skips a test
>
> Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
> run-vmtests.sh reports it as skipped rather than passed.
>
> skip() exits with KSFT_SKIP, but the EXIT trap then calls
> ktap_finished(), which exits with KSFT_PASS since every planned test
> either passed or was skipped.
>
> Signed-off-by: David Matlack <dmatlack@google.com>

[Severity: Low]
This fixes cleanup() overwriting the KSFT_SKIP exit status from skip().
Should this include:

  Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastru=
cture and scripts")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202003955.3607=
156-1-dmatlack@google.com?part=3D2
