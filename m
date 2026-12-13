Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185295;
	b=EcFKOCgWHqFEgkHFgFsPadheK6J4fhB4XYgaPtHQqLrTnfoddkQITVAjFmHSd3Uh3jfC
	 BIuv+G0VnoUdYqf3FleypCQTnrNn02B19MXVWHRn+SuLL6TzbqzqNWzAYNEuDkNzER2c9
	 9ORNkslxWInNLxbAyGXrJr06ygompby0W3Vh1zWs48FS7rdeYMOz0qf5s97u9zPgip7L8
	 ZhfWhGw47TaiOnuDQjyedxkleWlKShdNCQhZijEl0AotaNm1Vsn6nZO1bPzlnkNS6FXdf
	 hJLp62B/Xbb7rJm/A7JCTSBDPXfGNElJtnOWukjUSPPqgw7z6qSSo/Hpo8nXhH0YXKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185295;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pJ4QNc8KbUjrGNa/OZG++rCvyv5+s9Yiwt28fhz5Y2M=;
	b=pGQzWmlxc2nt8mGJ3GAaNekO0xCTh7Lc7mU5PIDpIzTzR4fZxWVPpJIinIBFt69ijXJ4
	 poxRlWU4FJvuRl+BbVFcBk0QyJGGWheQK2z7tm6DvlzGWCGnXxqsXBfuMNBzlf5vXKkEg
	 TqzPQEoavWbQNeoZQH+udCULs9UtdV/D8gZH3BCD8Cw//HCsI7gKeMI1a8Ff0RjD3TggA
	 R5Q9UwxIfZE+RuIF7qEnBMFDt68xQs3nvgDd9q2tGZrQh+yqJOuAZTNSHEHOeOKHqydmT
	 83EzLOfHDaIz8gwz7wlwSnxSqRKm5Djrszrr3FDmzEo+1/p2v0duAfXuY9rJG540CGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQBETEf4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E86606A32C;
	Sun, 13 Dec 2026 18:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQBETEf4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319D01F01562;
	Sun, 13 Dec 2026 18:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185294;
	bh=pJ4QNc8KbUjrGNa/OZG++rCvyv5+s9Yiwt28fhz5Y2M=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=iQBETEf4xOx1eWSgZaRDbqCKLMfn63zAtu897OP6Tbc8HRwUuqEQRrv5GfQy310PL
	 yhRkoVoWcgxke4lCJNrZ3v3xh6z0vwI4+LRZrqinlLJLb9c9adnWJvYNZXa8e7n/CS
	 z810ymS0m0h4YrAG6Y88NiDTLGsbfCAtWDPsfct9N6t+McNcYFLm4DLFCcaQKCsOSP
	 zNpbNjBUIIRjnRCoqTYJX7VdVjqqBJMjsjPIWNO8H4rY89NO8HeyxNV3+3d8wmrsaa
	 CrzKY7xbsAMkgd+E5kCA3BqTuHeiw5112B/spuaSlX0Rh9aQtRnPm67G30DBg+zeMM
	 ykgb+qW1e+VVg==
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
Subject: Re: [PATCH 04/18] selftests/liveupdate: Support building the kexec
 tests against nolibc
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
In-Reply-To: <20261202003955.3607156-5-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-5-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527473.320979.8624066861738260181.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2308; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=nXgT0GqDJZuP64XgAbFmqTcLlMnFiMOAZEOWz5sbUxY=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt7/FUdSnKZlvXMxQAkS4DKGJu1rJt+C9mhJ8
 jX2pc2SnaOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7e/wAKCRC7dyhM23N6
 3mymD/9du+WQQqUSs6SEmyFKNTvT0YnKbuTdpc0A2sE+kEkw75R+G0/gdPEAineuYYappR3LPRd
 oWB8vXWSFude85mxstmI8lu30ReNnw5/NXnw5pMTlPmFY3i3rIfIsjmn17da8RiVx7gAZOBOOj5
 5QXLKnxhKF/o5engH6qxyarPmC0Og9bpsvZ06g9AjUEXJETfPukLBIf+E72wemQEl6YRmkrDCRI
 I8wn0I6lLdpR85vK45D7SzxJsdy/L0OzCtEKSJ5PTcd3AeOnDI9tlCLGpxoZF3APh9XckQAl7gE
 J5rMCLudTXfRlxDv+736XF5pYxABpQTRYSmTj5APK6/MI9FBZsglVQLqoBrXNIApu7MuLSsDXq6
 mMICYtigYTTCSsmW3AIvEf/2gOid/NH2wOof3GMvqBndr+HnAFXo2p28w9T9XfWfEMzVyIyy8aa
 2iAKT96P5dR7AwmL0Gs7L0EoO8o1o+WcJiD1TDqXt6G1Xhf1HaLsurm3I8aZJ5TeOewG5LsqnGS
 svXp89CDkk1ge2YgsEI4xsbHBhCzqeggzj0Po2VP7MnZPXo0mY6MPgPII7+tchY5LiOPxhlc20K
 D9fLDDGyberWol2C389P8yrJAZExPAXSH/DwWKV0cL3YPheqBr8ZY08m4JoSfY9I6mMJnqxYYjo
 1UuyF+tydLZ0dPQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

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
> Fix two warnings in init.c that show up now that it is built with -Wall:
> an unused variable, and status possibly being used uninitialized if
> waitpid() fails.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  tools/testing/selftests/liveupdate/Makefile | 13 +++++++++++++
>  tools/testing/selftests/liveupdate/init.c   |  4 ++--
>  2 files changed, 15 insertions(+), 2 deletions(-)
>
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 31517a07f531..df0567e8ca15 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -1,6 +1,13 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  
> +# With NOLIBC=1, build the tests that run across kexec, and the init process
> +# that runs them, as static binaries against nolibc. vmtest.sh uses this to
> +# build the initrds for its VMs.
> +ifeq ($(NOLIBC),)
>  TEST_GEN_PROGS += liveupdate
> +else
> +TEST_GEN_FILES += init
> +endif
>  
>  TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
>  TEST_GEN_PROGS_EXTENDED += luo_multi_session
> @@ -12,6 +19,9 @@ TEST_FILES += do_kexec.sh
>  include ../lib.mk
>  include lib/libliveupdate.mk
>  
> +ifneq ($(NOLIBC),)
> +CFLAGS += -static -nostdlib -nostdinc -I$(top_srcdir)/tools/include/nolibc
> +endif

my agent tells me:
- On Debian gcc disables -fstack-protector-strong by default, so this works locally.
- On distros where GCC enables -fstack-protector-strong by default (e.g., Ubuntu), compiling init.c without -fno-stack-protector emits movq %fs:40, %rax on x86_64 to read the TLS stack canary. Because nolibc does not set up %fs, init will immediately segfault and panic the guest VM.

So, please add -fno-stack-protector.

-- 
Pasha

