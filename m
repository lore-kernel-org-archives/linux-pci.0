Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=AiREdgcRC0ldoSO506gSlYlc839ur2VqgIS+rjFoYg7JsxrXtt9NokxpaxC+/o6RbqYu
	 nhkSV7cmjcIXod+EJr3AYwhX9hVAMDhPZe9Q0zTjq7xKpD70a9fbYtnxcp0pMnazQk8V7
	 LnSIk28t0MB6sIPTuz0n1wcBkWkQ1YnJobBeL5DsVGi6+7ZkAc3gO6Yp8EQyiF7sZb15g
	 WAHN++socNQUUeteENwM6dHCaBDYGY7KZnIqT07rQ84Fxr5c6zaQlUkoTpXVZ3250/1TU
	 CVlI6Z7fmoEQsu+3v3MzrQYQHNJrgEfE5jAoMPKUMPiWgJnMnqkDa0RUid2HKDQmzgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uNXzcbXU4pBHVSh4SX+6Lb3FBfaZpMFxPtPYh3L/qvA=;
	b=Rvl2zDdLDxhMO/CNI/QaqTjKJNtkBoFpv60Yt6TDwv7XXQ9hgEQ71wbiTFjIG6l/ViCJ
	 2TGaaeKnoGcNjEeYXguZCBobEZh7Numc2zC2gRCC6AkShP+ZPd3z3NwxR7R55YK9di475
	 rUW9x+urC9QmQRNmsVFnAy1AoLpLwFCYxa74UTughhntjVykNfkKgFMOdaRjjWk9XKQrI
	 Ea1dRHK/jEmb9ictsy7wKNw0ffl1DUfREd4ty5QG87fZp1ulxJF8ypG3BJsBh06S41pqv
	 2tzVU8qKxB/3E67REIpD2KUaUpmwdH4wB30OeCbMghlb4/MJbMsZEAeKGXyEPBbEMZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EeaTdu/b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE88B606F0E9;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EeaTdu/b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66131F01579;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=uNXzcbXU4pBHVSh4SX+6Lb3FBfaZpMFxPtPYh3L/qvA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EeaTdu/bI3ZrmLB+kB2JiVxIrCG5jvf/EJ904MlC4v86q9wSUMe785H2f0WO+kTM2
	 oj1rPYSTq3UoeCxILcm362AjPDUtO6qvKS9gfBCChuEjjRBezUlkdiisDG3PS1EMQT
	 XAAvxROYgaWkuQT8zIY+vHfyGYjedeDR2zBUvW4Y4H33p0NL0h5xQOpYg7RaIdv9x4
	 jW5+gWELX4pQ+A9eTAVoc8y5XvvDNSbvEJ8Ah5pusNOhDE9+UJG3XUYRYoHzNFejtt
	 WMmbKxBHFnUys3mmiblHLoUQ3P0tcX3oUkRm7ie2cBN60W6tFU8QDlbtNaXfkxfah6
	 jrd+L9HFD9Ptg==
Date: Mon, 14 Dec 2026 10:07:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: adouglas@cadence.com, bhelgaas@google.com, 18255117159@163.com, 
	a-garg7@ti.com, linux-pci@vger.kernel.org, kwilczynski@kernel.org, 
	mani@kernel.org, linux-kernel@vger.kernel.org, kishon@kernel.org, robh@kernel.org, 
	stable@vger.kernel.org, kees+treewide@kernel.org, lpieralisi@kernel.org
Subject: Re: [PATCH v2] PCI: cadence: Allocate ep->epf before publishing the
 EPC device
Message-ID: <20261214-straight-affable-lemming-dbb5be@quoll>
References: <20261212074209.3139790-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b139-v2-v2-1-e2a51222052c@stu.pku.edu.cn>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212-b139-v2-v2-1-e2a51222052c@stu.pku.edu.cn>


On Sat, 12 Dec 2026 21:53:40 +0800, Yuanfu Xie wrote:
> cdns_pcie_ep_setup() publishes the EPC device, together with its
> configfs group, to userspace in devm_pci_epc_create(), and only then
> reads "max-functions" and allocates ep->epf, the array that the
> epc_ops callbacks index by function number. Once epc->max_functions
> is set, a concurrent pci_epc_set_bar() call passes the func_no check
> in pci_epc_function_is_valid() and reaches cdns_pcie_ep_set_bar()
> while ep->epf is still NULL; the callback takes &ep->epf[fn] and
> writes epf->epf_bar[bar], dereferencing address 8 (the offset of
> epf_bar in struct cdns_pcie_epf).
> 
> The trace below was taken on 7.3.0 (QEMU x86_64, KASAN + LOCKDEP)
> with the unmodified driver, while a concurrent pci_epc_set_bar()
> reached cdns_pcie_ep_set_bar() during the window:
> 
>     BUG: KASAN: null-ptr-deref in cdns_pcie_ep_set_bar+0x1b8/0x2b0 [pcie_cadence_ep_mod]
>     Write of size 8 at addr ...
>     CPU: 1 UID: 0 PID: 82 Comm: insmod Tainted: G        W  O        7.3.0 #1 PREEMPT(lazy)
> 
>     Call Trace:
>      <TASK>
>      cdns_pcie_ep_set_bar+0x1b8/0x2b0 [pcie_cadence_ep_mod]
>      pci_epc_set_bar+0x19b/0x210 [pci_epc_core_mod]
>      cdns_trigger_init+0x114/0xff0 [trigger_r1]
>      do_one_initcall+0xbb/0x3c0
>      do_init_module+0x18f/0x490
>      load_module+0x32dc/0x34e0
>      init_module_from_file+0x15d/0x180
>      </TASK>
> 
>     BUG: kernel NULL pointer dereference, address ...
>     RIP: 0010:cdns_pcie_ep_set_bar+0x1b8/0x2b0 [pcie_cadence_ep_mod]
> 
> Move the "max-functions" read and the ep->epf allocation ahead of
> devm_pci_epc_create(), and store epc->max_functions together with
> epc_set_drvdata() under epc->lock. Every epc_ops callback runs under
> that lock, so a concurrent pci_epc_set_bar() that passes the
> lockless func_no check in pci_epc_function_is_valid() either blocks
> until both stores are visible or acquires the lock after them, and
> never calls into cdns_pcie_ep_set_bar() ahead of epc_set_drvdata().
> The allocation depends only on the device node and the element size,
> and the new -ENOMEM exit happens before any device is added, so devm
> cleanup is unchanged.
> 
> Fixes: 3ef5d16f50f8 ("PCI: cadence: Add MSI-X support to Endpoint driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Changes in v2:
> - Do the epc_set_drvdata() and max_functions stores under epc->lock, so a
>   pci_epc_set_bar() that passes the lockless function check either blocks
>   until setup completes or fails validation with -EINVAL.
> - Add the linux/mutex.h include, now used directly.
> 
> Link to v1: https://lore.kernel.org/r/20261212074209.3139790-1-yuanfuxie@stu.pku.edu.cn
> 
> Testing: v1 was tested on the shared 7.3 forensic kernel (7.3 tree,
> x86_64 QEMU, KASAN + LOCKDEP) with the 7.3-baseline form of the change,
> using a 3000 ms kprobe delay at the ep->epf allocation: with the
> unmodified driver a trigger calling pci_epc_set_bar(fn=0, BAR_0, 4K) on
> the published EPC hit the null-ptr-deref in 3/3 runs; with the fix the
> same trigger completed set_bar successfully in 2/2 runs with no
> BUG/Oops/WARNING. v2 compile-tested with default and W=1; v2 runtime negative control was not rerun.
> 
> A reproducer is available privately on request.
> ---
>  drivers/pci/controller/cadence/pcie-cadence-ep.c | 19 ++++++++++++-------
>  1 file changed, 12 insertions(+), 7 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




