Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511795;
	b=V8pXXDw1KYiw2da12CBAqoPKwrCc+XtjryKPQVvi5ewPZW2I2EzUDYgwfE9PqpYj0Tx0
	 3peEqEIrDW6nmDNqGCKZTzw2Sfwe11fSt9PR81UDI12+gG6aFu2bYx4Ef89bh6CzugEPG
	 nYTD7lk6GtZ9qz5GRda8MUZebvwY0oaiKgIC/BmG4pCl5OOzGdIOmTxG9w/LjDau7zLwj
	 T0EoHnkVlx7OX9kn03bdtQy/ye+dm3p2m15ngpe4qwFkNM0lawQhMDLD8TmZ07H0WAk55
	 MI8ahA3hkHjvVrjPquSs+e1OkNLuYR5xdoEb0Mi+OFyQFZULNztIiYDLD9v/jt218KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VxA4e5p+qaGzsZ0hURNx6FPnu6IidSc6vPZsIrtgGsc=;
	b=GKC/BBsrGXkHudz8ynZufVt7nTQFr3/IOqKDGgx/3AOCgIZXlC11Hh32mWpUZz0ls92C
	 bUpJAttnQTIeEAFjBa+9TIZMEvXVrVFASX/0+MtFLG5YVXkdk6NG2vghjOWVAKqpJ2/GN
	 BqwVtuiOeuo9EYPuicN/HgyUOEoXzT08JiOcK+oIGrvakq+Z7OcfPu4JRXfpHqkYSna00
	 qOwyWWbSQcnSqd1SvQ0JxIu4LsY3eIIeN03yEBZXRvJOwxkutkKMJaqeYpFScCgtTE09r
	 gGS1JOJdvqGbR+eHkEV8vS9XfL7tkA6FtWBrJd7ab9qfL0qi0fS1uwxrP9ScmbiUFYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2VjUUOP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C2F606A323;
	Thu, 17 Dec 2026 12:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2VjUUOP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BCC71F00936;
	Thu, 17 Dec 2026 12:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511794;
	bh=VxA4e5p+qaGzsZ0hURNx6FPnu6IidSc6vPZsIrtgGsc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c2VjUUOP2YHH1rzH9eKeDyFQJ52YpReaOWRd6DqxMxntSppkcW/gYxtCZzXqUsH+E
	 1T4KJUgUBv0YhiwRWR7IY33U4uctaHA8jQV3i8zOEEV/unwJwlpzVVNHhb2ny0D48o
	 Gb/HKv6HgvHYSJSbvMMbSzlaAvuC5U/IMgtMdSZAz7uzbTXxraxbVfTfAY42/ycsu0
	 UfSSdwAZ2vAdRgJ/He29LoxPUea3aTVqI0b55N5NoB5YCaNY+AEz3kAKtS23AboBOa
	 V8Blr9+1lcaBqqe9UEaJhsFm7HI0F9ZCpEz+/IQXyK4d7A4I3oVCBMFQ0IgQTZlNgb
	 Ai47cPXZ47vtA==
Message-ID: <sashiko-outbox-275259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/12] clk: sophgo: sg2042: Keep registered clocks local
 to each controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, linux-pci@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-sg2042-pisces-v1-5-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-5-f0466c2bda53@iscas.ac.cn>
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
Date: Thu, 17 Dec 2026 12:49:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: sophgo: sg2042: missing Fixes trailer for hw->init NULL
  deref fixes
--

commit 746b1c45fd9a894a955325707f1559bf41f054a1
Author: Han Gao <gaohan@iscas.ac.cn>

> clk: sophgo: sg2042: Keep registered clocks local to each controller
>
> The clock core clears hw->init at registration. Registering the static
> PLL and divider clocks a second time therefore exposes a NULL init
> pointer. Copy the templates for each device.
>
> Resolve local parents in the provider's onecell array. This also
> removes the shared parent pointers updated by probe. Keep firmware
> inputs and the existing clock tables unchanged.
>
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>

[Severity: Low]
This fixes NULL pointer dereferences on hw->init after clock registration
(in sg2042_pll_enable(), sg2042_clk_pll_set_rate(), on registration failure,
and when re-probing the static templates).  Should this include:

  Fixes: 48cf7e01386e ("clk: sophgo: Add SG2042 clock driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-sg2042-pis=
ces-v1-0-f0466c2bda53@iscas.ac.cn?part=3D5
