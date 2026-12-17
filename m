Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502663;
	b=ehsjqz5sI51DcSPq8DeIfoNpM+LSWYsNNbJUMWNJG8QZy10tmffYPAxCD8KdXAcBR91N
	 K1A3Nf4TAuLu7uDNRWgh3o5IZxU6kleMP76+Lbl+DGoziKFpSPFH3QOcImv9YvFOFxqL7
	 5S294bazb9QTAPKc9gv66Qjt+0ygLLvyIwekPdF4s6r+q0FC3TSO4tEX2tS7xYtG2vJnw
	 titOSufy3/k/UHchBwFsnuBHAXxK3eklIAK3xHyXT+JrBXoGdpZA31gOFFdMxItbieyhP
	 TBYV48vU7kkjOY9a0Czo0KANbFD47V1UaOedErPpN/hkQtdw3Lv6Gj8gBJPyZobES2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
	b=cSSaYoS5sdY3ykLouQi6VJwmqaB/yzrhSuHRMP4nkGL9Gd+wkm69Tec/nZmVx3MpLYvF
	 0eMI2ZitHzCEf0VkG3ywAfTFKbILAGaSlO96Z6WgkI40/nStt60dWmNapvM16iRWrhTYq
	 KYrwx7abRSWSnHjxZRLqdHPuc17/xfize1bHw1HqS6n6CJHI0QpgsFWt9HJyocTgmRd2b
	 6yKb3WdLPOLbZti+UOMXOfpOaz6wo5qDwudFUTCpMWbS5kCCghsTnefDuDh0LsypNR7UE
	 0oPA0BYSz5/yV+UVdu4ySKP2yUEZt1QwCYDxE53udvokaSOEPSS53cx7yZsX0AC3o8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C56C606A32C
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 10:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C56C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso318152f8f.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 02:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=akrsb+gr06cji4HlwaufoKzCDlixBFfku6Fxlwn/cEc3IUIR8IgO+zZZo+JsozhLEQ
         aSi+QWgXCIjhhVMebLdhmXqDf0ObmfhmCAU85uJ7sTY8bXNPH7/z6QvwuijDTyrN9dpS
         WU72YjLx2DgV4yL9ugF5rq9x0zePbm7/LAH+yISMcXR5lJPHIMWZqPaMRvr8e0pdWv9D
         0ryHYvlbZ8F5Lv9wA+IsuO+xYgJRJkf0kW4vyZKrg76G8uLaLibf6paccDu6hM0JvQVU
         rUJF3S58FaAx4Sc6nu5W/bP2sFID8AD7/2iGPkyccrcfgCX+4dleIlGQixz+9+B1b/3z
         bJng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502661; x=1798107461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=sp+rMP/bE0A0g08WadX6P447GDUzBR17/syJLbiNHa/RSUXz2CO4m+ZdIoqNzo+ItK
         U+XgqcHDNNh2mbHGe4gTFNldUmNH3QpkrglLQLRYcs8OR/P2Tl2E0XWxIEcgZCm/FgPB
         2K39tvTmqL9FwDyWQ4mqPb2QQlFRwO+2fTGPFxQDW3ZH2wpQT9mxJ5DyORiXxvs04HaD
         OnKx126M19ZjbNb5pmPpImTxuHCqS0y64fry+iTVagHuxLM6W4XbR3JqLWRifhlZk31p
         dSCS54pSZIDW8G+LwzBJ2RPOq2WCQV5F9K0z129f60p6ueTWGZzZwulDa8uY1Zfl5fHj
         V7dg==
X-Forwarded-Encrypted: i=1; AL+hErHhlpSdkMa5pOZlnUXqbmUtT9k2so+wiYYQIjCSoCZwFWuUy9Kb/3ebR1cQ0vAx5WaSRRLDu8w2/JY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNig1FbjhFg9IWR67QL1j0vbfWknOQDxKZSrkNxG5e/E03y1zl
	ln+qrauHzBVkBbV7b+zhEDcwMDesNnYRZGowdZl+Av/5471PFwc5SaKo
X-Gm-Gg: AZFdTZd1ETyrFCN4lmWlSV+k1DHYyvEMrF+q9cevWTs+6Ot8RvfV8Be9fwPKK0bQhsq
	TihF0jlSBuZ4cHxfb4+0qhm5uZNnbrKAN6XkXnreq6eIRtMcCH/yoi6TgkQe5WPkZCsgy7gxvw3
	a7epktbis+nEOrg84LQVjgId5Yv7RJpMHiQ914fqJbb+r6k9I/hcTZAQMSSZMELCJOBtGVdLH1W
	qVERJFVfRBf24UchZSeVtod560n4xhCSJEWUvPP3KgUphG6olCYjRvtHSj0Qe8SrdTeuNRqLKel
	VD1cFHVvMTvHh9WfP5fWa1vJ/MJlzZbRvxZiXGizJHYNnxl1ReAv7OqY3oNg/8D3+DXx6RXG2gq
	tGwQmJZO6SmlKLlyWAGCNtHPWhAXqIVZyB/XD9SuTXhanK8dnz3F5ByHjVDpzyw++nSa4WoioGy
	HG9iN/5OuMjIlQ6RmzfKN86dhoxbbTzhs2pZgpeBcEwkQesMZiDxLXDrSPQ5QaTtPTemUeImJvi
	efO5YX/Uef6dbG+dNoM5iGs1b/O/9APTgZZOIgjEP/x1k3VhDf30LLFJriB8yFwF/QOQEY/Gs7G
	74Z3gsmCeG6IwY5/+BvbRerSbKStqHJf/+HXxQj12m2B9fY9o4r3s5dSkwX4RmdYWoPjRhrHrvY
	zOjxckRYDM2yS9ibiOgWAB+khZMcW3xM8gef7RnxHnVYPpWcyxsccDXwExdYKqeX8EGsWcF60tc
	2zdwCSWTPxrFH0tA==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830;
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter

