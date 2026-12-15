Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379184;
	b=qOLCFYhYGJgkWKzY7WeVkk1wzCWTTXOMfd07TwopXcT/bPYY66lE71uGqMWZYukrBmYF
	 2pURPcfcR7eKGuqK2ne3qfcHQbSX6NehzxCo+JzOVqhz+wTohoF+XwXrqUa4374XRrvPc
	 P2aZQwDDkFSiaxeuoSBhuwAELBuzMnSd+zPzThJY3EYE90yszycIi8QUKuXOazjwP2QRU
	 hGSKopTgPU84R2uWgZsFiO+UQYCx95fwecON6A5NTfhJQt6kUcYwQrvt4UhUH7SmmKQSM
	 4aSi6KbSUtGycOBmaRZMDVL28K4GZX23tcIXZ1iMx87AdLAl/1xQNib7me3C0nbPAtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379184;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gKXBobjFot1LO0LcofW0YT+Ypke5oDiA0G/Dwb5O6RY=;
	b=L4OXdJCwn33Yo4SEo8FyIc/bY6jkTzVXPtV1qHuF1BiMzb0RwoD8XILLA0UDQbynVzS5
	 wZ3wRX8SlnmhXvLj0dXCN3tG7YHu38S0gN16bIObw8UZL7KisalHEa+bfSOkQjEej8gPE
	 jKd8VcV1w3K+ihgQAHIuoQLXY3kf4xWNNpIweK5qGrqLp6KN6ZgHf7JU2gnLvDCbxK1Cl
	 WomDeA5SUj8HBTxRtXKxeiA7Dj7HtbruMQY2P7d6OgWYZ6s38jUoN+dlAWiUuUEwKXaKQ
	 heKaKF6k49bHCXL9Z7bD8/g4eYW7OKiGREyQihxOnJIyDl1HSsebTyibFN1cQrD8ZSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGl8BRdo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAF6606A327;
	Tue, 15 Dec 2026 23:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGl8BRdo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B630E1F01566;
	Tue, 15 Dec 2026 23:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379183;
	bh=gKXBobjFot1LO0LcofW0YT+Ypke5oDiA0G/Dwb5O6RY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=oGl8BRdovmsPxgEKz3onS3FaqvAqLAQKcAx/2yY768Ov2sLU0UgWR4ZGCIm6zICv/
	 pGR/uE6wceJMF9JZL50ikshDOa9HlYQuVIjZwdtDCSiG0XCt1IpsvA1NVgM1Mtf+nt
	 v2pNJiv6uFKNA8UwDzRf7PmGLehx9XNdZyVmhlNRXxPIwWRtiCGPsNeEYI1oBcon5P
	 xKkOi/cnm3mdVhuzwP05M5nP63YWPEAHFzXZ6EZUUHuBiTTqGTwue/TTynmOFEgbSI
	 JJSg4rXXkv2fELASTqV2X8d2XRKiRgyiI4Sb5okM+1soMeAQV4wtskthEae96vWqGj
	 Gqq6LIsGU94Ww==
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
Subject: Re: [PATCH v2 04/18] selftests/liveupdate: Support building the
 kexec tests against nolibc
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
 liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Jordan Richards <jordanrichards@google.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <tatashin@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>
In-Reply-To: <20261214182938.3188494-5-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-5-dmatlack@google.com>
Date: Tue, 15 Dec 2026 18:59:32 -0500
Message-Id: <179737917280.3358903.874349470694858049.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=659; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=igyvdwiAC3HuKwwaGGPGIzp5QA9KXqxAnni5OsJO+pc=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrIdRqu9QwNH8ngJ5P6Pd/BF5JjEAeQqamK4b35
 xgZCsJJ5wSJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayHUagAKCRC7dyhM23N6
 3hZ0EADH0gq/BBjyygGRRPeebwZzjn/BuHPKAIfk4ZmOFEPTlUbCjwQgmTJyYDDXTXG3bpAEBqI
 oneEyB+Hben4kDtp+ypl+FW0DSj3uu5MAfcvDuzNiLSfXpHpCHeGADiS/oeUitua/dIviWwsyaQ
 Z6Jjl40SI9GmaO7b50zi8bE8qL3vWZpMB1571vXJT90rxos/3mWayLPnTYcOTfO8dE5b0YOrDht
 rd2w0jB4cberhcN4BMuO2738kEpBf3VASvcXpOf5zDvpUax6IZ4wLt0tgScYKyV8RRlLHDWqZnr
 sKwlAVWEbFPFg8P2Y5B3oUxVWNwm7+mLnhrLqgZV9R7gP2OCGGmerFHcMPcxQAiFeOXcHP0awZD
 lYtTvUDu5uyjoDN0j8NjD9dLGlhVdyeCSSaKcqxZR6bBvsfLhM5/rO9N+J+/IrExPzeLrNRIZbP
 XkOReoiFhALdr8MUx/deoEavqUFlskbJR8wooqTscE+dwLzKL3xaQpkzwkvPi67Sb7/WUaR4Ic6
 jpijOIKXjfuyB5ItBpiipwtba9OdE0q8RV4qL9CRsv0ysWGRaftWC6T04WbGPzWsDqeu/RsIlr2
 UB54aL8WenZIWoeo22zJr0f8xMewSu/YSJdiFQYlWGwpaLh9zZjX6r4+ZSiEfqSg9fBldCBTFKC
 HZ8Jy0jcMTHKG0A==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 14 Dec 2026 18:29:23 +0000, David Matlack <dmatlack@google.com> wrote:
> Add a NOLIBC=1 mode to the liveupdate selftests Makefile, which builds
> the tests that run across kexec, and the init process that runs them in
> vmtest.sh's VMs, as static binaries against nolibc.
> 
> vmtest.sh builds these binaries with its own compiler invocations
> today, and this mode will let it use the Makefile instead. The
> liveupdate test is not built in this mode since it uses the kselftest
> harness, which requires libc. make clean removes the binaries of both
> modes.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

