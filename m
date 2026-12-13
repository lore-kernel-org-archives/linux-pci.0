Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185311;
	b=1wbfAT6Y9doKaVlcvwvsufaUeRPvAGeG5RazAfAIktx4GNoZz88LgwqxNNY5/Sd8lKp3
	 DIHTmtiy3IlW39cEaLO5djfFv/YuGL2KPwqh1w3tw7YRojry8AvNtRM2Teb5PGmJGllzN
	 GCj5Xg3r39qnBhUI+IPB9Q825gT+WfjPBcUwt+MKMatSag22FsXJJCEcaQptONpITZ8R3
	 Tmx6WazbKtElV+PhnY3dQqMzrM9pV1SrodW4jLk0HbEDFatvvdpVWVgi0kRN3Fg7S6TA2
	 PqTZ/rzhof/DWptnqaED+Yh5nNYWSTJAWQ4B1a9wga5FZ947hYCUK6ELyzWx1pOLBvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185311;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LSsAnW7IoIrpEv425WZRB6UDyrSSn59CE51kubnkiSM=;
	b=N2maoZ8RnrSu76WV8Lw3juVdgpNAvLwVQZOWlVgorONPCbGcDh//WUtRTB5noC9L9jUw
	 r89EgPlrtx8DNb3HkKk6HBC8mwQn+SDfILwv3665w4HIH3OX47AmxRpt2la8jVjHQkhB+
	 izZripWgqxdivtHd7uA7Jo7P2AVbWn//A5y7c0hHF+xEfSkrSAuR2hIXalb5Y7goh03Dr
	 olp1HOPbNt9Uhfv7rVfOK7Ka8GD9k4AE0dVKAVLjNPTzoyja8HE3+YYFaXIpwVeAQw15e
	 G+Se+bNUAGlkAPMAz5WVIMoQFjes198+zaaRkHB+h2Xu+pkoeER/6/X6PpMmKxpoGtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ed5hWi9A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC18606A6A4;
	Sun, 13 Dec 2026 18:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ed5hWi9A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F2BE1F01562;
	Sun, 13 Dec 2026 18:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185311;
	bh=LSsAnW7IoIrpEv425WZRB6UDyrSSn59CE51kubnkiSM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ed5hWi9AS8dCyQgEDWew/aMXSA/MtzcznjhL9cKD8yYZB+0c3nD5YwpeqjQKu3kD5
	 NXIZeK+1yV0G2y/2M9BA8JTi3Jai108Legd0HaMxMhrvBDQ6sWk2u5R9qSUiFeGkGC
	 nJyCqLawnsXFj9nO0V1+PGZIDrpU97oQI3302D8lgVyfTSiKmXZDrzUSl99t3Xv0vh
	 Zm5KyYKYFeJwMhkiuYY745oa5FKZ6ZkUpkojC5JM4qEuYMGXPyI/TULWPkSFeYIudm
	 xwJ2LIT6QfgI9ECjX+pM0SsLDnx6JfoJfezzehtw32HCssIh0Y9EaPa0nz6hpXVsF6
	 ++h7m40+xcN3g==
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
Subject: Re: [PATCH 13/18] selftests/liveupdate: pci: Add a test with an
 endpoint on the root bus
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
In-Reply-To: <20261202003955.3607156-14-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-14-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527480.320979.9435948084691670651.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=527; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=mivpdG8y2cbny0Y7jHMBHP6LgFH1ef8bhvtME4AXRiU=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8Crt7csn789HOpcM1JGQ3MccGPIF2KYcsuy
 zKAHqglayWJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAgAKCRC7dyhM23N6
 3vfiEACAL507Wz5/bVQ5n5+zDXHUnOB5TMucMoXigl0FgA/Q1/SK4zAt2/wXg3xcvXBiVI3HIrI
 cJUTVDUdNGywYXiEghyxlWAcRKmlWoCqjjADmrB8l+UDNsVxOMo6pmo+j4FfwRLHaIqFqWjyOiI
 JplBEUsTCnq98JDNTTH9Rcp4xnD9RXhf5+i3Kc7OdyIOIn9l5yjJ4jjnYSok0E8Vz0+AXbXhEJM
 UG9qK4/xwgLM8UmGnbfvoFrt64aeXH5sH4uFWfLx580HIS05Vk4sPLMwBzifVL4tbDt+2E2lutG
 Q7VjPmFuBTLeXz8diX7k4lnJVYT9b2BxcVJQMu3aykHjrOrVLYcDfYTZKfabrDGogX/WdsBywGK
 BModFMsJ6loWc4M60UYsxxsdU2sU+tVr0UnnT89yWGrxA8gD7ckksvSPDmwWdYkgSxAKqcSliKg
 eg5jW0vHxFcqg7uBQdEN4x80rYyxYLUQG5jwxgq2PyqxjDv40z/CYCeXLkcq4l7TDUxVUki7Frr
 VmFvRWZzKuSWGfUhOWw0Hq01d5iWaaxupkzgLVzzLl4o2HW0J9hTfXbjQuVYGiP1sU4iMUEmM1U
 yGrA/1D7vhTQx2AAE8vpVirZwKeOrpBqF8F672XMiHl1Cg/8gkJzU6QE0xtJRTJoW4OFsA9n+vU
 +E6LnEH6qmhr42w==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:50 +0000, David Matlack <dmatlack@google.com> wrote:
> Add a PCI Live Update test that preserves an endpoint on the root bus,
> i.e. with no bridges above it, next to a control endpoint on the root
> bus.
> 
> QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on
> the same bus as the IGB itself, so the two endpoints are placed at
> devices 2 and 4 to keep their VFs' routing IDs from overlapping.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

