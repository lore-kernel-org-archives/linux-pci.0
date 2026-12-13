Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185308;
	b=iyC09zMilrIAlCp3H+tVm/0u1TKFR7g6R3p/VpA4FhAFXO9iXtIz7V6IEzyczhCtH7Ih
	 MsjS8Jj9dSLhAN6QwtVEIMglLxZURdOPjQ529YBr/hTTIximd9Caixsab3EiXsUHaIrQb
	 iRbJlKu+u04RhXcty1dbQw2njRbR8/nqJTHh4R6uTf1flpYKFvx78Uwkw3za1hf27Mw3n
	 qN/dogiCa4XKLxg15j9sOHeAElXt8ZemTi2pe9UjQx5LQ1NAp1NsHQX4dvCChAKppm/mC
	 NfkDS5sh2O3i93zSnEem4w1nJI3ZZOlKKGEMHIxSPt5thlyxOnBqGQmyNOfCPCCjaOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185308;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+pYdEmJdDMqPl3yC5X0N4RxNJ3ZmwZiPOaA9ZPCEP4c=;
	b=HT6JyaaqZVLnB/TWtg2T9NExbXYFbJnuXPXItWBSf0TIPiprDqgCHFb4froDbSq1EADq
	 fd4qiGDfjGFyXlECA56sX2zCda3YBswlq7ixBsZmjRH4cso6/JDlS+0eLJPYnf0Bu3h29
	 //8a9Z1QHPfuI2xr7Wx3wnlGje8UEtUnr7zh+/bzgkkeBtpTOEzWe+tYH027rQB0Oud71
	 sfdJO5oQGiATXEW25aprPlTpsyzI1No8/i/iIcjiTB01HGF3vhU74vLWAtlb4TNK8YoEs
	 CnuHOFOmvcLvfq9tRTmNt0V8sd9aEza7BQ1f9xlUlA78uLyiqoy3O5SLbNIfaaRFF5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cWZTE/UU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1581B606A69B;
	Sun, 13 Dec 2026 18:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWZTE/UU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2CEB1F00936;
	Sun, 13 Dec 2026 18:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185307;
	bh=+pYdEmJdDMqPl3yC5X0N4RxNJ3ZmwZiPOaA9ZPCEP4c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=cWZTE/UUdvWIHntMO7KuDHREGv6UlwSVq1cJ/1Bo1zWb4kruIhpv/FrkhP2tPmhyX
	 o8Qrx2cMpqO7A93N9cOD/2dB3eJ0SjsjpCebN0E/n0E/GiCgtsPaAt4lsV5QSesjix
	 I+4jXgRbVorJkjb3p3aSViaTNosQtlM52PTjftkd+yr5JxjE4m2AnA6U9Z/ClAshKr
	 LFDOIvwE/wvHWbWN3WzJF/IyskRQwYYn1Gzl8kFqCan2l3NeCptrXSy7mLlt/MwDjP
	 gzH6eqv6JhRW2LBxtp6C6DVK8e5CFWHJqLnXr5nipp88vTNsh5cIdt5QU8eg/e0Vvy
	 BvRX3AGSY483g==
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
Subject: Re: [PATCH 11/18] selftests/liveupdate: pci: Add a test with an
 endpoint below a root port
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
In-Reply-To: <20261202003955.3607156-12-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-12-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527479.320979.17443225096464200705.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=596; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=rZ2XCrz10zdGfx5P/6DBNYaE/UIMXk/yKwUeJt+QqNk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8C0oWY826Iih1WNAZweOCxSgG6eK5EzeDVo
 YZV6NZrB0iJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAgAKCRC7dyhM23N6
 3i4lEACeQQRAcv/tWG1ALmxk4WRIPO5b7b9T7hemGnzRAGF8KPBwEyaV9StU0YzYWREwdfWKTf1
 icpVz7KM6rhQWgWRcIW+bag5eVhu/SnrjnnyynWTyAbIWOIQkI8C0u22KCNqtgKY89Yr0lUIca5
 jjEGA6D3G+yURwSnY0iWsL+zOL69lN5Zl5ERSvQm8O89if4UmNBYchMuTAe/Zmeh+/jYa34TCec
 K8OYfLRThs5VAPkDIDJGLFAlTEj62P/PxLty98MBAj/64V3ruAe5qxvdmI9qcIdQv8dCotV++x7
 yf2NdBmIudI1awNibqZHxu5turgE6q9la2sYC37W7CsVeGPALrsSS7P6GduYINiJ+U1DNakHmXF
 zFGEvP1P0wjPyozqg4G2XhltbTJ8TEfpX5XbHn8Mr8QwJTNofsaGZP0LoiGymuPCUoxHPU4UNwV
 fbg2Jts9zgOWvfvOw6QfF1ZVsWz4voOcKXf93iSXGnBnVZY+/+aRp4c5tqgEIkA7Cth+eT4/F7l
 +hPRImMDSQp7xPZcDnkG0mxCJ8K1S5RVkefsYDcjcE31g/P4IdyLC5htWt1s10bkvGKfrgeqHR9
 kLLRpKUHYbeW9TMZzc8RMkc0VoLxN5IIsejeWNmF1R3zCdycqFbHju0gnAJplgFT6uYM/LhebvV
 ICLqU3ZkNy4v6mw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:48 +0000, David Matlack <dmatlack@google.com> wrote:
> Add the first PCI Live Update selftest, which preserves a PCI device
> across a Live Update in a QEMU VM and checks that the PCI core keeps
> it, and the bridges above it, running.
> 
> The test builds a topology with two root ports and an IGB endpoint below
> each. It preserves one endpoint with the test driver, and binds the
> other (the control) to the test driver without preserving it. The next
> kernel then checks that:
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

