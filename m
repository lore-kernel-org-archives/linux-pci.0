Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185320;
	b=w5jmqAszEdTDrNKxFBAeuhVbsX066M/xongpb4IzbQrJj43dSyJPP+yIuNjUGXuFXZts
	 Cj8gegZO5jGuz0YJ9qjGBpTO4MO1k6hDnHslufenoVM/z+nR+dhW/3hTtUGmBf1070v0+
	 B66Vs2onEuBU13wu5YvPJICxisyp4vfo3Kz6ItpISiKgMPQNwaAQRNMis2IAX/dEu8MK2
	 5+j+mKFXpyMx8nkRO6W5s6BXLFWOncsZO5/XVOpQPnuPBBv8qQ1RubBe2NQclWe75F2bN
	 kZF2w2G28kTrPbD48sSuQnpFlxstHuaLoemVkR14BqzOh/HySnQK+2tc6lNFWG2YLlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185320;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wmZKTH/X5blpZfgTAIbNzzhtufPohb52Q+bG7r8TYyQ=;
	b=r6xC3zi/qKauiO7iamWXP0HVbdJKHw5k4BuR0xLyIdv6K1sb+oj8r+D6Lujvz2sF2Orj
	 vmUhWvoNfjqCeaoKvPBItKjFAY3cs/6CXJf5nICLM+siPGNt3i8IDd6kd3j0W/jspLsgu
	 OzEyXGzl33EN6XQvGt3mGI6Tdxm54uwllDLf98daebIHlRKx2Ok64Zro9QzA711+QHkm7
	 XK2tYUChCkRyVYxuU9OMUlKPQVwUtx44yTfb6z6qx6UeDV0Szbb5lyd0k6zvDXkuYNrRZ
	 6+r0zCLZAPeS5Gh2pglidhtSdwdTi3jf1yhllnNScM3CfBu1FGdPMDC+XjwshXDFNSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7EjNWUd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD6A60A2608;
	Sun, 13 Dec 2026 18:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7EjNWUd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649321F00936;
	Sun, 13 Dec 2026 18:08:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185320;
	bh=wmZKTH/X5blpZfgTAIbNzzhtufPohb52Q+bG7r8TYyQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=l7EjNWUdjqR66gG+hF0SAtXfpZOvKfEnxmNvTzt43pI2lx1dnzdqmc3rhMB86PgyV
	 nct/ITMlPAN0W9u6hQG77CdCO+E546qycPNrPBu7Y5EDGPKCewuoGLw+K4CVN4+CTY
	 WQQ1AGARNsaZawUrUjjWzyplZ9iycf9DVigwJyyYZI4G3FrRsXuuXRbuvYtoyywR9b
	 rPwOIrsYkIcj1zsgWT4bgcIfDgsMt/WBiZ+f/oGWOPCHG+qKL5LNh7+iVmuTdOeUyv
	 1JMeWPbwBi0prAt+SZDGHtVdH+bmoEQMCKPge2+obQuZnLmov/pOPC61CKZZNrxbI6
	 kEqzAovQLkxGw==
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
Subject: Re: [PATCH 18/18] selftests/liveupdate: pci: Test ACS with
 pci=config_acs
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
In-Reply-To: <20261202003955.3607156-19-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-19-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527496.320979.4658498151151318243.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=467; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=EtACP10+EidpGjJfRo1brtZ90tmPw8mCZfLSAgpCtwY=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8EM3ps2GfSAUbw+t6UtzTZkka+Bt8Xmo6Zh
 W4+m5A1kW6JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fBAAKCRC7dyhM23N6
 3v57EADAyi73TI2jAvsBjcGkvbv/1zephn8W/6bUSWWL+xcTRw0fKtcO17XNmqCM7Y/fGEjNR4d
 mBIxR258SGD5xszufBDNjY6MlzVNmYR0cQe8nhNIXw3dOYyJyAoZGlMWD8ZALcABgXNgM6B0csC
 cboJrUzRLoUSLead5hwKp5plmyXSFKSAkI5yu5Zfor/9i2xWJyLfeLSHYt8+kbeOYbqcVpXJ3jh
 vETvXJZagXZh9LRcOJvAabGwUinDHPIde1jcf+kU89UeRGGcKJoxsyIxDnoMA1FcITemDYsFGXn
 Wux1SMm2IaRGCSOy2y7TxSFJ9yHJaECxYm0jLBBJYaGc6GUYKIzix3MuMrbcvvXvRBZTreLtb/E
 /6BrucE60RLEaHw48e7QXxemkvvueGv3GbAfG6RrVe2B54lFJam0Moa4Bp88mm+9e7CVlYNTgEa
 pQekYMYIClOAl6R4clBjUkk/w7ZxIdMnHwSl09BlGiLbBkUOehY4LviAXbS8SN+1ZZ4UBgEJb+t
 taITy4wnzptYlgJkVgNYrsB2OWDJtTwr4oGLbfFtlJk4JkY3PRkjmOmCcuBvTQx5NXFJJOTO2CT
 oLxfUxsPCR1D9+dumSs5nQreAym5W3lXxqLPv1qL9wmvt6kZBZsa/KQMb0SLxyusjMwm8snahKb
 4trX9xE++LAQ8ag==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:55 +0000, David Matlack <dmatlack@google.com> wrote:
> Add a PCI Live Update test that configures different ACS controls in
> each kernel with pci=config_acs=. The next kernel must keep the ACS
> controls of the root port above the preserved endpoint, and apply its
> own to the root port above the control endpoint, which the test checks
> with -x acs.
> 
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

