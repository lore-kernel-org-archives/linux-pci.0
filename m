Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185318;
	b=TZcXI0f/z4N3OCM0VcoMAlpO8WlNeEeKA4TLc7wHSOOUlP+i6RVjPa6t3o6AM4qzJa4V
	 22CBlymw14TllcjMaBc6csyfuK8ddyAg9x2pzZcK7WjUxDu/oJRRP/zWqj5yNzcRQoALf
	 4nrgimflXiE5CJW8GelA2VHUk4Ch3qnaCgfs1ylC5rzSbhQS8TZAoUW/OoYDsU0QfC+f+
	 5Y/ScAe2Q0HVloGohFMxQLGW/T86iwhVU55zDVqmP+Na/bTgTNWC/LMvCQs3RlVccSY7U
	 NsvpyQBd5rqHZ042V1j/Z9+v2q0il1e6G3JrZhZ7iLiq0K6yQchpMWC+AmJPKuIlZEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185318;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F6T/jBa6wFXpCXhIKBJboexJkwl1GnrKL7ncNmzggLs=;
	b=4whJ1bxra8fFXInMb5RictU0zLbkP5oFtFSj5zzyr7XQCyUPjEHVe8iPLURS7e1sm20T
	 ieqNxn/OUPzLx097nyXStq1qSpoPvA0feAMIc2q/IkDBBW6TIQo5HjwbgHf/0C5VMtKPf
	 y2zZb3AVJbb394aPpUyT+V9uTNVVLj1kX8ZlOudYnhSoS27kmaDrCF1qBT/rl/RdfgSAP
	 zAVuNRwNdXqf1xuBd6eiym67QcSLEvgS7NTZ0tulNTB+WYRrqzBX+vBHLNZ5ks3oI6Qbl
	 9D6Xx63GcxySb4NTVkFMS8u2ohdvyZ2z80AQKMLtsE941gcH3+MlZTxZfDQydMHbcTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqwoHe2A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53776606A31D;
	Sun, 13 Dec 2026 18:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqwoHe2A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 914141F0156C;
	Sun, 13 Dec 2026 18:08:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185318;
	bh=F6T/jBa6wFXpCXhIKBJboexJkwl1GnrKL7ncNmzggLs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bqwoHe2A+lKpW7qkvqHdlm0YJ0qWzSAVyBWzeDtX+/1gFusVWVSBoAZQ8u4vYrFrV
	 j9LAhQRLfJKwHYZ8sYRiB16ZNF11mR/2fnfpBdPvxO/1iSg3PtGtXLAKk/al+L+srI
	 T4ckJbD3cBQ9hutDIXaJt1FA5/7f4cY+NqVg44s1ZYzijM+2CAIJz+zHrND19ow9HS
	 TSO2bOAbH8CJ84kGVPNl4dU1VDYa+L10WrV0vhgo+MIeMXe6oujrAcKh/Qk2st2jlc
	 +aJm1O/bTt1UeXKGIz5+zrXRivLr1Mh2k9r3tczks8i9jF0L4cxnVfN1JbJW6zgVkB
	 fxx832+hsZRug==
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 17/18] selftests/liveupdate: pci: Test ARI Forwarding
 with pci=noari
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-18-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-18-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527495.320979.7575670596735500825.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=690; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=qxpBpyCu6OFi4odTGoP9XI0LI7rbNZKsAQJRWH4jlHU=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8Efee9lvXzn5ASK42FgmP8wrZGedsPdiiWN
 qf1Lb0WzVSJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fBAAKCRC7dyhM23N6
 3jf1D/9oeMRAzfdpy+lPz2Vq9c4A1dNMoOPNFYtLLxmfjWMw72eZlQSaTixjQs5IjGf8iZaEJ7y
 wmtFHf0/SQXxf48NplsK8jdpN1U+2K6uPPubHm9Gm1D04hR3n5tvV9VDM/32sjmKH57BjgHRSh9
 hw4P2xVX4QUVoG/NyW51vtyf7TM4OFzBABHbb4LGn6gTSPTfDiTl0acKiG9buEHr6QB0xOLplhw
 6QvBAm107Fd7Cds5yKTtfjXV9xSrJY8A55Bb7PHmwGCvdZ2t4FBPC9UEGN8aZzGtIsSO7QtIk7y
 QrK4l+5a1fyDn1LhcROJpBvHfLG4r0eSGH7R00RMe571SgY3J7OF76JlDnhbVY/G3Gl2q++976q
 VuIThAXUtKdvWyXHk2mxdZV6XT+BMHiikzohOxhXG8QT1Tz4d9tHeBQNHqtvASZiAPPayGLQmmC
 ftbdYeNc4rR3SNRbmJKiUE7d4ZMmgBbjDbqaMRHB54R2Y/P4kox9pdsB2GniB0+j9xK5SKbzcpi
 inWglUzBIXWaqeosTGNr2530edKgu0Blf2m0bYkFQ8/vjujd63lJB8eYv3S/TIRgow77OapUosI
 dVRkGPB83nIzH/HQshR3bOBUEPQ7UD8W+0U7P14VskvFatQs/4pi6P+HzKWVgjKJOvcdS9HnyBX
 ka7zD0IGnTrHiXA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:54 +0000, David Matlack <dmatlack@google.com> wrote:
> Add a PCI Live Update test that boots the first kernel with pci=noari,
> so that it leaves ARI Forwarding disabled on the root ports. IGB
> implements ARI, so the next kernel would normally enable ARI Forwarding
> on the root ports above the IGB endpoints, but it must leave it alone
> on the root port above the preserved endpoint.
> 
> Add a -x option to the test so that it can also check that the next
> kernel does enable ARI Forwarding on the root port above the control
> endpoint, i.e. that pci=noari took effect.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

