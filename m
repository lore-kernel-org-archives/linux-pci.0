Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185302;
	b=GMB/2UZB1rFqwX/k36+542Zb2ineyAFCj6SoaGxa5nZ0ZV0Ynq9Ws/NZCxFt6/5F4/fU
	 JijgJKj7KDZef0mwvW0gYFKEpbsWF6WoCmRKeP6YRooIrsSiI4YX5S4aj7cEd67CuCkaH
	 TrknfRnwHt61uQmmNmwCaI2Issum9qmxhq5cuvtPmNS/PvtRiGzNqpI7ZNwZxqzsZhXR0
	 uDEjtu1h7sdUoO6KiRIsKAv5Gt0UmiBRrI60bmrTqvuAy4IMCRVrf2n5v/ll/tcGn3udq
	 v5gmwnAYLfeczvnxjw7T4rwW8cH5yaFIkbxGbqIe9aljB6ZH0Op2AQIsIeNPn2/JfCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185302;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F+vW3MAM7l/ln7Z8r98r77zqa3I+PBjfmEj+PedNMX4=;
	b=rCwJEvNJhJEtbMip4vuxjViL4Vh7Wf2DPm4ZqC4rMgE3OK9q0FtMUPw51Llmwbvrrh4z
	 jkc3LuJ39suDSYl8FezGwxE8So8GETQYBewo24CSuPwqNMU3hSJ+0cWqsw0xJmMbYLlnO
	 0gbGoaWwZHK4G3Nj4UXnyl2BEBOC6oLyTkgEpgr/Tpx/U8I9bOIrsSv4H3kij59klY95A
	 FamtKSoDMwaQkZwPZS3qGlAR8NOIHoIlzsAXOj5Te2sWNX888cCvlNAvZJ8VNgMp82iIN
	 8jOiih5oFSuC+5Zm6htZ9u4N+sN/NXfx9wchba+M3ZoTvZaOWppL9YkhCP0fGzYL/BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMU2MLxm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55571606A338;
	Sun, 13 Dec 2026 18:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMU2MLxm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F691F01805;
	Sun, 13 Dec 2026 18:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185302;
	bh=F+vW3MAM7l/ln7Z8r98r77zqa3I+PBjfmEj+PedNMX4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=SMU2MLxmszuXqZaI8eaGRPG9HDAtnT3p7HdDUp92I2YVGi+eFUt3b+w0wW2rfzv0W
	 1sf6I7ypjgZgTuRn18CKKdDeTHyUw8SyhZL1lSqBwMcMPO/lRqzGnoXfGxBgpy26KL
	 lcFFAHEe2IrPS3IvPMPxVIO4LLRP8j65owA3YsEiV6w6twGUL/Zo5Xz7YB1RO12MYl
	 6I/5eVOrPQPQd79aA5CPRSoieEOlcFsueo2UrPPZ0bWBZt3kg/Il6ZlPRUebnU2jc9
	 9jV/waa1Fkz47/q32iRMw53VrtPJNbhEuM57tPLh33iA8AE7mX9eCYrazbNoocWMko
	 kFyEgzw9iMunw==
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
Subject: Re: [PATCH 08/18] selftests/liveupdate: Support a different
 command line for each kernel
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
In-Reply-To: <20261202003955.3607156-9-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-9-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527476.320979.125991631566252352.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=633; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=5wpjhHWAfeqcDXXzUHQLIniF8buvXBQSDs3FrzZ1IVo=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8AhW4p1gnAHtoJLWtEmPF0sp4wUo4pPo9VB
 3Vwz/Wqy9KJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAAAKCRC7dyhM23N6
 3q92D/9aLIct3EbdYSvAFWVQ/tlQ1rJi79Xrs4U/OccM82oLxVbqcqGTeg2BHxFwdPtFyMehCdP
 LKns+SLwonsjS6H0wMOdF7xZIbzTRjmMapbA7C3szKm8ZujDswsav5sRKB92d16YmDivWrihxN7
 87wl+OaeFnQyn/LPS80SfG/HIDkXmorkMMe0vKwqI6TKAQi+hVdGbcVD8uuOwjzubjvwjO0yI0g
 mT9wrekjzjpwrsBKxEG/zkLf1jlJlKpnC6cgacspGI3lUZ6WODaHm2RREDplh9tIJqErN3mN0+P
 Jr9LJuB/X7p9kGJc7beVnDxAJOej1frnajIXlsFn2KZpZcmpRvw56WDuFsqIq752nNSb93pEZUk
 9wIEaKRTWkTdHp3ufhF76d/WPA0+nBNFoF53UkPVMiRb/RBgD2g/S1Y7I7bkVACBtKdWCcJdVVL
 x6jb8fN2u0S/Q8J0ClPShs4UntskgKZQ1B1U8JIr5ns9OaJDlnTuGFym6cHHAIGy6xv/y7M4l/9
 MmsUuGH6YZ7S+653Xe4bzbgWLASuEFK4CgBKBV8lrr9xj1bowdytBExrtUD/G+PHbuheGc0X8f5
 bJJ/uFDNYNNtKd5v9odFlT1s+Sg3/qk2HDoUvtCmAfKpTSHZmD2uub6iSEfNUgGtomgc62QtqwX
 81b6iiJzAFhCQnw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:45 +0000, David Matlack <dmatlack@google.com> wrote:
> Add TEST_CMDLINE_STAGE1 and TEST_CMDLINE_STAGE2 to vmtest.sh test
> definitions, which are only passed to the first and the kexec'd kernel
> respectively.
> 
> When either is set, vmtest.sh writes the kexec'd kernel's full command
> line to /cmdline_stage2 in the first kernel's initrd, and init uses it
> instead of the current command line. This lets tests check how the next
> kernel handles preserved state that was set up under a different
> configuration.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

