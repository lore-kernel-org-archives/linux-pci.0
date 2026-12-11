Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027949;
	b=w9Ong+klv3xFBKvulqMfgGkSwLlDw1m2yzQbMI0+796HS5XKx7dPboPWNgIGoKDREFIF
	 jrgfREwwzhbjLKJ0JbiZCPdq7jtthqVtrQ58DRKI5qeEpZTTdMjhGQij5vAl64nhlggg0
	 UTj/Wvs2lpp1cSmXxJME5hXGVTL8KWbt1NIzo/JXz4gwYHxya6LgUojWFdMMdtVn3hQqq
	 cZwYrjnZGxaLvJ1tI9pO9EI9TuFRyHB7LaHQGnONEROo3GdskYu5qf2kceF5xhvHy6DGG
	 0Yi7OLefxs/FIw7D+e+CA4xESwDqWqHZUsu6ZY1K3luL0TA72XEEyTjfeOaHTAIPxGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027949;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AFI6DkFxhnVaW1oouiBtrV2cIq0f+6qHhuti21kyl6U=;
	b=HTv2QzZCXr9YKKE4x5pBq7YGbZBPEZX3m2DbVk/odKinvKGWcMrk5dw0PTWMAaXUJM4K
	 u2E3snlRvKP6dyG5iXSz+9NhDxJ678QtaAiVTNXnEGXUdvfiuDhgTvdQo+ajY6oAPKyeX
	 6Cbakco+GotTLUb9YPwsEvZB7RIraFVhI3iHcG5udQqQ3+SzFAGSMIKRnehqch/8C5irE
	 QHTMgrN/6D2h/iUwSwVTz7WBsBCsqUzcHEl9tjLDgKiFxjpOsxr+DVFOh2aZWBxDejLX6
	 AY7v990rcFDY2Y6Ke/39sj0bCu8/g0suGm6CvMMtiJo4w28FlbX2/RSQiEOedP7oPuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvaE4+9N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CB0606A31A;
	Fri, 11 Dec 2026 22:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvaE4+9N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63C011F01563;
	Fri, 11 Dec 2026 22:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027949;
	bh=AFI6DkFxhnVaW1oouiBtrV2cIq0f+6qHhuti21kyl6U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CvaE4+9NLWzWmeMHN96pDu68YwZyTUjf1qQROT2aJ2ALCrGGs6y+mXOsCwklcudWl
	 Tb5Km/hkodjJ8BFxyWakz5Hc9zi5/xdo31sHWvhQ65efCkG4zfkyVvV20nJJgZCdIO
	 wi8nqqVnG79L27lyL6XjfkbOh9hYuAHuF+lVTsAWomHH88dv0g1IeihD70tDeq5Tv2
	 0oS5/ciqhXGz19E8CJVkmwUca4SMKRdZqmbjr8lu3NvIG0u4+wOBfL25c0NpB8ZcaG
	 1+ThVqcQ/QnbEs9P/g4bLT+8/HC0Va4HyInQd7jplyaT5pqEizIiOAv7U4ZqAVbyYS
	 OcdAF2wPGiN6Q==
Date: Fri, 11 Dec 2026 22:25:39 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Srirangan Madhavan <smadhavan@nvidia.com>
Cc: Alison Schofield <alison.schofield@intel.com>, Bjorn Helgaas
 <bhelgaas@google.com>, Dave Jiang <dave.jiang@intel.com>, Davidlohr Bueso
 <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>, Vishal Verma
 <vishal.l.verma@intel.com>, linux-cxl@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, Li Ming
 <ming.li@zohomail.com>, Joshua Machauer <machaujo@amazon.de>, Alex
 Williamson <alex.williamson@redhat.com>, vsethi@nvidia.com,
 alwilliamson@nvidia.com, Sai Yashwanth Reddy Kancherla
 <skancherla@nvidia.com>, Vishal Aslot <vaslot@nvidia.com>, Manish Honap
 <mhonap@nvidia.com>, Jiandi An <jan@nvidia.com>, Richard Cheng
 <icheng@nvidia.com>, linux-tegra@vger.kernel.org, Alejandro Lucero Palau
 <alejandro.lucero-palau@amd.com>
Subject: Re: [PATCH v18 10/19] cxl: Build register block helpers into the
 kernel
Message-ID: <20261211222539.7d6a3286@jic23-hlaptop>
In-Reply-To: <20261205041453.3946529-11-smadhavan@nvidia.com>
References: <20261205041453.3946529-1-smadhavan@nvidia.com>
	<20261205041453.3946529-11-smadhavan@nvidia.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat,  5 Dec 2026 04:14:44 +0000
Srirangan Madhavan <smadhavan@nvidia.com> wrote:

> Build register discovery with the built-in HDM helpers so PCI enumeration
> can use it even when cxl_core is modular. Export the interfaces used by
> cxl_core.
> 
> Signed-off-by: Srirangan Madhavan <smadhavan@nvidia.com>
> Reviewed-by: Richard Cheng <icheng@nvidia.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
