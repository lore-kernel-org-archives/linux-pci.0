Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502097;
	b=AICeVyLNvdhz6JKUxzg+u0Ej8xjmBP0F0Tv8XfEtivNu1n5wgi7LMxu7Ergtr98bRXZ0
	 wfo7ksOHxnqyHHWHMbEWVW6yYtfEvklMKH/Z9SCsn5JEPZ20LGs0kA9XWGIrdRc7pmoiW
	 zV7c6zQzNj8hBdD0H1va5RGILt+aEb2MxZ+wqfbZbg63NFLqfyotqlSbsodzJyzj3gapv
	 5jbpA4aw8k3bMMOzSuqn2vlVzoYUtBLChPZlnJ0W2tGdX68BFGONW/bTQcckaB7/G+7b5
	 8D6Wc0xSbMPit0LJcu/A1dnyctXpIkekZS5H2Kw0Yhtn9rHqBwTyWQ+suiIRciNl7jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	b=5N9PKDnvlCjMGgvWl9xKlIbyvqy5blgsl5fejCq1eBl9/H4D18rFTBcJfnhalmWrnHxm
	 7PtNak5EbN5uG9Ysv06aN8ObmtDSylEP90rrgEXztn4//RBlE4NVCibyQ0lMNJqeEqieZ
	 1iKe207SuRfqV0WqYspF2LvdT5Pjv8LGMFq0VaIwHLAsWpCNH5wC+Al3GC/1FVn/xR4Tl
	 eN6A/t2b8Rn2Psdvi6yPyKjCtbt7Dy3+nFu0qVlUo13CR7qfavxgDuc9/u9NfP+Piy1dT
	 ExU3Wn/I7fVQxeLMHKmeFMC0TKYEmOSJswu+mG3VKWk/bUXBYlxkfQEDD1sL3UhgD5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7D9606A337
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB7D9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e09aa5264so337753f8f.2
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=dLlYOZ3b6mtkqsXBM5CNXU8CV9W4EfkRq3JZrlxcYvELe3ZojgWQx2vi/r/dFxRSoe
         4q6f7QuzGdkEU+8c/dzxWDssIM+3r75yhe2FsqegJKJw7B8RUnI3TIW0/Udg+ILmkZzD
         ulGt57NrAdZm7+stAg3yG5St3OuH4i2f4MTk2Epi1vvIN6MRv3G+1L6w0sQjn0FHA1pw
         siVLt4wwjWWpvMsiC0NCZjubI+b+R7RTwI2RBDKeVK0FA0pGi4SUnjH1J45vgEWpmeFZ
         cX/vihYe/K7sCeDQljhaWtGJO/3JHYgykZ93hAn6hwq3ylcplK+uYSfmuZEidijS4Ba1
         EZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502095; x=1798106895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=JJ/leuHH146B3I7BRgWSPA3CUw/cJEH/1BMktsWHg5Iq5vYK52cvGh77mEd170jWeB
         jZAcQjAc2YkeGwLDG2nY68/oUCXcB3YrXQMKYgym5QuE9OCVRi9o5WGIPhw6fhfZ1XFn
         G64JI3px7fvRJivo5K1aGUSphO+u81z21BhIxAXQRC5qW0v36Uu9Fba1xgFvd0TRuUNs
         UxSIkEIZ2WElrHrrL4Z+iLSvwiKewv0QZ6lzZW0jM/62HwzDlkx6SQaKc37Quh5exbxZ
         O5famDd32vL77MRSY63vg+vnLIJrydRVUDZDDHb+LYG//hwpQjf27k3sTxKJXfywwoe1
         mztw==
X-Forwarded-Encrypted: i=1; AL+hErGRJ4Puho9uMmRxiSvODoYdupEypzYhrA6PjueIs1xdZibCflYJdxhWc8/iJ/X9+Dv4k8SGoQh0Fjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwR07dMJM83zcPYkKh7wPvMmtJPCgL8ynJ9yOyZy87qCypwJcR
	3P0oYeBJ4TcORxsLNMDZmiI6XgXbzxDmo9DVWJ4QBED7plUZ1UTycUps
X-Gm-Gg: AZFdTZekxFl+2Vx+nXxzqEIDhV2Z40HHicV2CslGyIonlBZuyDFh4y8TELMNo5gFA0A
	dXs6afN3zYQ9vOT9InknSgqFgyIGjeNzMiV6gdD8QIMQG4ztRGa/O/thMQ/cLb8z0TO4TQbmmYp
	7KMbKO4J+PWHtGBRcLDS/s7NFhgylfMtCvJa1rU+DHuX4X9kIL95jqJ+UWhGrW/0oOnhWrfFXGl
	Tzwsqz/+oEUCnXW/Pwn/iBsGQcDQV8baos6t9uh/8RMnmVOpfDMSZoLZt/Ujeb6x8gxjnJq5lHQ
	7di9H++P0bYm/aPPIVoQ4RwZqiXa/DE4wCr22Nojh1fojU00PEfFpVLexMLaeDx/FEVITH9SWJz
	GYlLXQ7i1RPzvwZN0Oy670/BiAlSimM9ylRQTbuCb+Sf++/iC0JowXRRY8tjI0r25Nkxx9sokQW
	tg8SDgdCth31M9cj2MkwIQRHmZOp8F4GOcEYY4WfSxMXdMqNbxEE1ZVmde3lGzl/3iHNkbMTkgh
	ujYJlAoV60EWQ0mjoMInpYIYrFWLYdPFEHXej+KotydJz3cdboJxixeSk2mWbCJfcMBo5Q/METf
	berJ42idZ9xCzqm8wjepmLi2483J4KCH6p02TkONEFk4zC7K4Y40T6VnSxXepfbriHpSc+7v1yP
	NM1lFGevMqY0crvfE9GuPpfZtYaIE75j2stghS2b95ahqLd3QdAHVjKP1Tu9pwQROwKiCkc0uoJ
	Cmv0spEcDZsIZuOw==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781;
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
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
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

