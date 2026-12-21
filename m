Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=204.191.154.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872526;
	b=hIi6a6hZjpueMBfC82FboaavAYAMAqI1PxmcSIBXugkhaL2DgIcCm8RLmsm4Xd1bwA8a
	 v9gbqh8B/oN5ci56sgGWA9cZz7TYFJFgz4/gfOTeOms5ELT0EokT0uRX5S1e1UiOhWHiU
	 wE66M3kjVnrGVbbN+kM6Ojn2YHjvIgoLs2pyWyA53JVh3pqDUFVggR0IGhAL1ftS2HFjP
	 mkMfUzAtZPIYlDfDZBtoLNJUIwGnqzbZW8dFKEAgmPkbUl9rq/jehvllcQOte3QgGAhs9
	 4oGShxfXI22CWn4wpwtBrxaw8rm6fu1SFE+XRqBGgYVKrPbWnLXgV8ueILI1dN+gr7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872526;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:Subject:X-SA-Exim-Version:
	 X-SA-Exim-Scanned;
	bh=lw+C+AZU4V+uZAp5FouHkKMI95SW0HtWA8eEiqrzfr0=;
	b=i4fh6mlHyn8ZhTg6QRr9uxln1SKfz7TCqkDuaFHRMAPYLgf3RsG0AASIQEBJjZgBKD5t
	 Zj1EibLK1aQ5BfwZnuLkv0Fo3sDdQfmHQ5BM42CMHxLA8EZxJD0WE7yeaTZKLI3I43Lya
	 AMPRRuFydplb30p4lzKQnk1m+Mby+3VniyJ05oAzdj2xIr5woYccyyCX4uVCxhOrNBkNz
	 6dKjBCMc8pCGzmn1NICwI6RblcIHyZsD4abn40i405V6A501ivi3l84HxSIMLvokJTfBL
	 9sr9/y7AGFFbLWYFTVs1knPn41zDG8RtFC7LwFov13Q/M3RW2lUZ31Jplk1c54CbyKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deltatee.com;
	spf=pass smtp.mailfrom=deltatee.com;
	dkim=pass header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=mbcgporI;
	arc=none smtp.remote-ip=204.191.154.188
Received: from ale.deltatee.com (ale.deltatee.com [204.191.154.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0702606A686
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 17:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0702606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=deltatee.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deltatee.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=mbcgporI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=deltatee.com; s=20200525; h=Subject:In-Reply-To:From:References:Cc:To:
	MIME-Version:Date:Message-ID:content-disposition;
	bh=lw+C+AZU4V+uZAp5FouHkKMI95SW0HtWA8eEiqrzfr0=; b=mbcgporIISv1MkmXQeTaW7g4Nj
	6Xzc+eaYTNq/q7bWUBENgKtoVizz6gVO4qxvr0OumhyErHnOVajF9OMr59jco1Ec/4sm7IxzMFy8e
	HyVxbRKZImgWYlOJEMgWD8Tt+zQO3V15RygGNSn2zphp6HHzgNJWdAccY6LSh3mENrK+Vj2MyMSer
	XRu6kFddPCZSG1NAnfqeRWRFVCi/S+H/2KmPzpAfUGZsmO3NiffZ0dSkM6R/W7vcQQ/dRmu+/PM27
	j+gzEUZZMAN8MEJrp/fh8qylAYCmEPL3CeuqkVTinszGy9sIzbUhRXImICZsfQWgb+SV90R4Cb5D7
	qRbWtQPQ==;
Received: from guinness.priv.deltatee.com ([172.16.1.162])
	by ale.deltatee.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.98.2)
	(envelope-from <logang@deltatee.com>)
	id 1xfglp-00000002R7A-0KZ6;
	Mon, 21 Dec 2026 11:01:57 -0600
Message-ID: <a5ac3630-83ab-4039-bdd7-236be4832aad@deltatee.com>
Date: Mon, 21 Dec 2026 11:01:54 -0600
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Andrea Parri <parri.andrea@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
 Ilya Gladyshev <ilya.gladyshev@linux.dev>, linux-pci@vger.kernel.org
References: <20261219003149.13259-1-parri.andrea@gmail.com>
Content-Language: en-CA
From: Logan Gunthorpe <logang@deltatee.com>
In-Reply-To: <20261219003149.13259-1-parri.andrea@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-SA-Exim-Connect-IP: 172.16.1.162
X-SA-Exim-Rcpt-To: parri.andrea@gmail.com, bhelgaas@google.com, apopple@nvidia.com, balbirs@nvidia.com, ilya.gladyshev@linux.dev, linux-pci@vger.kernel.org
X-SA-Exim-Mail-From: logang@deltatee.com
X-Spam-Level: 
Subject: Re: [PATCH] PCI/P2PDMA: Reset failed mmap page count before pool
 reuse
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)



On 2026-12-18 18:31, Andrea Parri wrote:
> When vm_insert_page() fails, p2pmem_alloc_mmap() returns the page to
> the genalloc pool before resetting its refcount to zero.  In between,
> an mmap() through another open file of p2pmem/allocate can allocate
> and map the same page with count one, which the reset then overwrites
> with zero.  After that mapping is unmapped, the page never returns to
> the pool and removing the device hangs in memunmap_pages().
> 
> Reset the count before gen_pool_free() makes the page available again.
> 
> Tested under QEMU/KVM with an NVMe CMB as P2P provider, using debug-only
> instrumentation that forces -ENOMEM at the vm_insert_page() call site
> and pauses to hold the window open: on v7.4-rc7, the second mapping's
> count was reset to zero, and removing the device after munmap() hung in
> memunmap_pages(); with this patch, the page returned to the pool on
> munmap() and the removal completed.
> 
> The bug was found with the help of an LLM, which was also used to write
> the fix, the changelog and the tests.
> 
> Fixes: 83014d82a110 ("PCI/P2PDMA: Reset page reference count when page mapping fails")
> Signed-off-by: Andrea Parri <parri.andrea@gmail.com>

Makes sense to me, thanks.

Reviewed-by: Logan Gunthorpe <logang@deltatee.com>

