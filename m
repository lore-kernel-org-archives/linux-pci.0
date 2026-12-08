Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749474;
	b=Q4WDa4jn80PoodB9hX0iDem+1NhO1WpcsbB6SPV3GLGoByQDDWrQtbG8vdMMLhFkF59E
	 pkDBzVv9hstn71adBFuBS015/Pk1+jBw7rBb/CoGybMcTix8xiEpsI/kxfiRhnqMR7VrZ
	 6C1qaVVZNHTW+Fy7E4K3x5J+YKXQdCvYrByK0Toe6gECOQiXeWyNgK1Q/SY3rDtAe1eEU
	 WIhLg6XNtZU5/lbh9yroQ72uP5RTaLB9ONDvWRPwyegFQCpBcydXy00X/x2vnJteAFcWt
	 D/Vvni8qokPiXl7LZI9xzcYQ1jxlyOpZcvTGBTV8qYQYH6nkrNEUJfg48QAzVVCJWGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749474;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IfISRfd7JbNHZTBG+6DVgl9Mh97mGh3H3j7e/qtCQ+c=;
	b=H7LOpts2yeNIQqu4AXYg4DOPp3FFlFP7BBep5nUeGXjdbBclZYWAdowT3JURe4y5AmGH
	 DPpZY2SceJs/tPUb05jfllxDZctu4lb8C00Mfr8G6M/62IxVR9AI+IBTm4XmfRvZjqEay
	 Xy220L0mo77lckr9pM40SAfylZinQtRGj3Tyr4R+pHSJu9w1PrG5/YGOMeOQFotIP5uEx
	 dz2kdcH5y8iiFcmEO1KLXy5Cvuhu1qtbsfhnZcglXLMXb/J+gX3FfRqXbCzAM0B03T6Sz
	 iTfRb1GWifyKVLRURcw0LfjHbgaubVKpB42e8jaBs2ptHMu3yDjTTc6sSlyvGAcI0yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPDgf8hc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DD2606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 17:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPDgf8hc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 483C21F00A04;
	Tue,  8 Dec 2026 17:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749474;
	bh=IfISRfd7JbNHZTBG+6DVgl9Mh97mGh3H3j7e/qtCQ+c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UPDgf8hcIN8QNuJETGqHM11hs48sun5HEFb9S+u1WpSr12ImBnSs4ucF/6MtDbpA8
	 Zg2a00HjcnHZTlB0i4S+quKHk33XvEHRLVqFIj5RojMN+LXM7JmQ64aGfJISwlI+k6
	 v1b01Rb9NyqSRyxvU85NtUP2+3l/lbuvLz6eBT/MEa6oGn3syDJrplpcKxMbRhMd13
	 GAd79+EKSnWDKU/Fymyra7brgSfaLzh+DvKNL1Ckjusld+i0EnTrfQe6TWMttsjtT7
	 0pmoMtnBcOMDUqdQAMNOt4+Q4dRRhK3ym0MTp8kqu77qIllDPKANfIPFlLkoWIKH8s
	 q5OLAvfuk1Xjw==
Message-ID: <sashiko-outbox-257135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: stm32: Add atu reservation for PME_Turn_Off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Bruel" <christian.bruel@foss.st.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261208165142.962459-1-christian.bruel@foss.st.com>
References: <20261208165142.962459-1-christian.bruel@foss.st.com>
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
Date: Tue, 08 Dec 2026 17:04:33 +0000

> dw_pcie_suspend_noirq fails to advertise low power with a
> PME_Turn_Off message because the MSG TLP was not reserved. Thus set
> use_atu_msg to use the generic dw_pcie_host_request_msg_tlp_res().
>=20
> Fixes: 63a562b33a9c ("PCI: stm32: Add PCIe host support for STM32MP25")
> Signed-off-by: Christian Bruel <christian.bruel@foss.st.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208165142.9624=
59-1-christian.bruel@foss.st.com?part=3D1
