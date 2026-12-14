Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239279;
	b=OlM8tsdJm5LGBR4U2LqnUBcWfKHYaWuem+1UsabWfsV8NF9eaYQD1GficgvlphtMSCnn
	 FQ7FeXNs9uGV5ISFP7RDH5is6NEO34WSl5O3SXvtFrYoNcUM4KixbzZtAl70F52i7w3uz
	 Orvd1iIRHyEal4jHhThgvltSQp5D0weGJKsoolJj9sGxCbRr10XXEa/Qu1udiPkIn96oq
	 D68VpuZgzbKM2juvomHVkZmP4Zpw5VHFeV4HOYtg1lSpFIkph1hEonxnNlallLbL9eE8m
	 YAH+lBnWamR76qEwi31+HRse8jRjRxQF9U4TecpaCrLJv+r05IWg1Cdnm7GU88KcqnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Bz4fj0LCSSbzOBk+yHkBu2T4VE8DjweYT2jjvXcDb5s=;
	b=5poUzIwrKr5soM2nFKRRODyTQ/neato4bL+nmcORtrjsW1ZTcvbZnwRMpA279B30aXGL
	 r/4DJVuIBbKRCB8odn3F2Z7rphPAr8+bvhiLU/PPYuq+MPyeqEeFQgroVdRUYOFv0NTqo
	 M8ZjNInxWTtZ76Yu6cTyyoi+wMgTF324ObRnbLYYHZsj2QP4kealNpoAEPb+APmBc+Oev
	 NoFtB8iggdY6eyOuHIDnT+ncb4FS1fuEz/UAGu//ZUz1Q+uygltbyafWjL0vYM82kC+9G
	 w64hnmMnjHwRtaz35p4pQkHEApnJgEnBg+lcn2aRcgbH63mUJ6gyTLea/QzOGsSxbGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJYhU125;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8BE606F0C9;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJYhU125
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96B61F01822;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=Bz4fj0LCSSbzOBk+yHkBu2T4VE8DjweYT2jjvXcDb5s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PJYhU125V56a0/tShzrA+MNmcPxaevqo6/5FfLH1+sU7ur1BCQjj0n7FHn6zh141o
	 fr8d8DxBVtJw3r8UEDzAkXheA87Roypfq3eKFnt/yKJ6oCkunxEv9ZSjd/undMoKN2
	 l9gx5debE+tVDtFiu9oRbMhkS6drKrepnHnrtD7fL1r5aAD53erNUkBr5Hx/IPR5VB
	 2D5WvLcDewgoVQJ52pfDsGnsADM4zfq4QcnJNGo20SUZyl0OjdvHtoc3/s6yw2miZj
	 cPVWMZ77ul0coeGxdhWOQVOg2WTBGXg36A38olCHp5An2wM0bnrjKiHySv3D12+Yh7
	 J91U3wWKkTS0g==
Date: Mon, 14 Dec 2026 10:07:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, robh@kernel.org, kishon@kernel.org, 
	linux-kernel@vger.kernel.org, adouglas@cadence.com, kees+treewide@kernel.org, 
	lpieralisi@kernel.org, linux-pci@vger.kernel.org, bhelgaas@google.com, a-garg7@ti.com, 
	mani@kernel.org, 18255117159@163.com, kwilczynski@kernel.org
Subject: Re: [PATCH] PCI: cadence: Allocate ep->epf before publishing the EPC
 device
Message-ID: <20261214-laughing-pegasus-of-holiness-d3bd2f@quoll>
References: <20261212074209.3139790-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212074209.3139790-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 15:42:09 +0800, Yuanfu Xie wrote:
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
> devm_pci_epc_create() and assign epc->max_functions right after the
> EPC is created. The allocation depends only on the device node and
> the element size, and the new -ENOMEM exit happens before any device
> is added, so devm cleanup is unchanged.
> 
> Fixes: 3ef5d16f50f8 ("PCI: cadence: Add MSI-X support to Endpoint driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested on the shared 7.3 forensic kernel (c03c1a14507d, x86_64 QEMU,
> KASAN + LOCKDEP) with the equivalent 7.3-baseline form of this change
> (devm_kcalloc). The race window was widened, not hit naturally: a
> kprobe pre-handler module busy-waits for 3000 ms at the entry of the
> devm_kmalloc() call that allocates ep->epf inside cdns_pcie_ep_setup()
> (filtered to calls made from that function). The probe side ran
> against a stub device: a virtual platform device with named "reg"/
> "mem" memory resources, passed to the unmodified cdns_pcie_ep_setup()
> by a harness module, with stub modules supplying the PCI endpoint
> core symbols this kernel does not build. With the unmodified driver,
> a trigger module calling pci_epc_set_bar(fn=0, BAR_0, 4K) against the
> published EPC hit the null-ptr-deref shown above in 3/3 runs; with
> the fix applied to the driver source and the same modules rebuilt,
> the same trigger completed set_bar successfully in 2/2 runs with zero
> BUG/Oops/WARNING lines. On torvalds/master b83b037f934e this ported
> patch was applied and passes scripts/checkpatch.pl --strict; it was
> not built there.
>  drivers/pci/controller/cadence/pcie-cadence-ep.c | 16 +++++++++-------
>  1 file changed, 9 insertions(+), 7 deletions(-)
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




