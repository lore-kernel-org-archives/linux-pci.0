Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913360;
	b=r0Y/ikFsBgfiMQCWfB5GplLmZYfwh4RQJQyld5gIoV26w7DZn1PJHtdNEC+VdJ+vMLxE
	 Blk9bJ+wdzo5Q/x4pTfeaO5iNl3m0MJ/rtFvVLmQKg22CzhW46lwHJfT3R2k65MDF9/DZ
	 xkl5MJPaTROkTH6Xb4lxo0xVga1SZuD/3JWUt+vGIsu2X8juV1zAM4LZwnFwHpGUqf7sN
	 o3qbsJzsAjQ1mTZ2n9rC/syEVhxLbD0kLenccK7LLEBpuWBIvRf1G9Jwgt/8i1w7RnvfV
	 cw6YDMfD86IneO2ETtjb5cBin1ExrpFSMdcYdhSFwI/DkQTn/Kxe5sdpemXO+Kf7YyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913360;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=M1nKmQxgSyYzjxK56D5xoYY0AaAB8g5L980ObFLVgTw=;
	b=079Y+sWAf/5VRnrYNn4WK3xp0Cj1DKYApbqiezEgfqPWy8tKZ+Kst7OJ3yfvXLeOeSVA
	 74zL9OGB+Zd/gMploxgZDNJFsZ21n7Olisaf+bI8OTMkDHTvEFfzphC6UBOfzXJzlfYHW
	 dbNNuvekIq2RVBEOehgVx1+wFB5OWTUZFcINynRaRVtOCCTsuvxAjP5rLVaPf8CUJO57n
	 PBAv6vqY6qHFnNMyuhWv6h00EbpJBB6GyOJEFZyentAfo1zxwSGyXzp85WMHopyxIgG5p
	 ibVtoefyKxx/XFiC2IOHKrbDwyQFts81bnM2TQDBpI/AJHhVSLhV1iFn7i1E3KHpavw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Er3cJG/2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA02D606A334;
	Tue, 22 Dec 2026 04:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Er3cJG/2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802041F000DA;
	Tue, 22 Dec 2026 04:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913360;
	bh=M1nKmQxgSyYzjxK56D5xoYY0AaAB8g5L980ObFLVgTw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Er3cJG/25zmjV7tHWuoEGpUXrAFpOZKbSe1R2E0jy7Ju53BiVrXSHFv5nzSDrTbtV
	 mMoNNka+EH00nSk8IPAu5a06alS+G9KU8ezUg+Mle5ia07dxq2beRnws+yrTfwR+Rx
	 q58dLHzEUPlDBgC2++sbrin4FZISePY1pW6FPwCLV1jkjJ709QAOEKDcKw1kVk0V61
	 jcwPbvSmiW1gs6XPGH61DPKCIqJb/RyVkpTFHrM3K6PpW5EypmYPRZVgKFTYUQ92a8
	 j6hOk6vFVa735QMLwN4N/o8hPRDHWcypOHduwFLONEIu5N/R2cXbSC5H7FMgLA3p28
	 Av7SFd5qLBwiA==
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
Subject: Re: [PATCH v6 02/27] vfio: Export various helpers from VFIO
From: Pasha Tatashin <tatashin@kernel.org>
To: Vipin Sharma <vipinsh@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, kvm@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 ajayachandra@nvidia.com, alex@shazbot.org, amastro@fb.com, 
 ankita@nvidia.com, apopple@nvidia.com, bhelgaas@google.com, 
 chrisl@kernel.org, christian.koenig@amd.com, corbet@lwn.net, 
 dmatlack@google.com, graf@amazon.com, jacob.pan@linux.microsoft.com, 
 jgg@nvidia.com, jgg@ziepe.ca, jrhilke@google.com, julianr@linux.ibm.com, 
 kees@kernel.org, kevin.tian@intel.com, leon@kernel.org, leonro@nvidia.com, 
 lukas@wunner.de, mattev@meta.com, michal.winiarski@intel.com, 
 parav@nvidia.com, pasha.tatashin@soleen.com, praan@google.com, 
 pratyush@kernel.org, rananta@google.com, rdunlap@infradead.org, 
 rientjes@google.com, rodrigo.vivi@intel.com, rppt@kernel.org, 
 saeedm@nvidia.com, schnelle@linux.ibm.com, skhan@linuxfoundation.org, 
 skhawaja@google.com, vivek.kasireddy@intel.com, witu@nvidia.com, 
 yanjun.zhu@linux.dev, yi.l.liu@intel.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261102153656.1431701-3-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-3-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334513.2593083.6833484114579500474.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=577; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=Y+jXxlTDWvBONe3hOUCAHauI2pkIaLP20+Gi180gXaU=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsH7nSffwUcpRU4X+vQTyu0NAxMr9Rd+69CA
 W+m2uacwUOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7BwAKCRC7dyhM23N6
 3qyMD/41y6IAPah208zMdUJ6Kq97MXLGKsHId3kp2FAOi/V/59Bi0gtwgJT442CcH41IeZpOwK5
 1CVXetfI4XXG5ycl8SxVtzu4Gcm5yMgmMCRROJ6bueRe0+n3wJpnt/0T3Bjg94G3zVoc7hu7GlM
 fL4XYzJ7GSlSmSw32/FgpbW+F7OnTG5HwS3IlXNWrSB+PnN6ukzWTDMzKSFOYJhiJulX7hqkzk/
 h4yYMm6snT0HFlmUDQ9vbWFhc2GU9xunFa7LQXk1K53Mp3aWoCb1dfu4dCLu67qx49NKotq36e+
 nqdNlt4h0wsKr9Dz2i7gPBKepiC0xKSGCODC+YlLnzptVFhGRbMDNGwJMFNJeqCCNrgCtJ2sNuO
 fmw4Qf5aP3JB0Tlubo8Wiv4FuqamaLPg4BUIK0FmFPNERnBZ0W9XdAgaNZbNu82KogH3K1eRsGQ
 mTHMmUWWza2vcegAPzO+Wh2SWRjUGQZW6cJZhgJinBAXJRcGPbcL1PeRoN47zJk59MI6gLXKhv7
 mHW3ZSEgqmwuF5++2gGjMt5PVqek4g31jJ4t1Y5JXBWhmXGJbaIJszdBh6Fl2gS/jcLpUk8K/yw
 QyAssP4jup5geaSTsrdxTYT55rfBjWQRI2COGp1wT57FBrMTBSQh8ogny1BjFsGcEYxG952KQf0
 I/LYvxDw/5LlKJg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 02 Nov 2026 07:36:31 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> The upcoming VFIO live update feature needs to access various helper
> functions for its logic which are not exported by default.
> 
> Export vfio_device_from_file() for other modules to use it, and make
> vfio_pci_ops non-static so it can be accessed within the vfio-pci
> module. Remove static from their declarations and add them in
> include/linux/vfio.h and drivers/vfio/pci/vfio_pci_priv.h header files.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

