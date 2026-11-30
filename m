Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047410;
	b=Pn8EdZnI8Az9Qs5hGTRqRg1cb7HEwZ6DjJuGvF/V29C/3VkVlQQcmg8tluOAX04FdlyU
	 JA+KqQ6bXwtyFk28nwH08PvujXG9mdbpMy7LYvt+AMmIEs5M3EFpTop7HcEnZMY5AWCTz
	 gUvCPsT+0BF39IScVYUs+cGv2SCkrJTLjWyI0dsSbfjNd8sj5KBJbgQLZ8WvktHMVBk4Z
	 DCywKkGrDPPJtKATYhulKC/xwGDwLxlAO6wn5xZbt6P8D20HaCqKR/YcEb4zRexTGJjzn
	 hjnhp0Ew32xDHVpaaMS8JfahX77L/XOGhgv9ujVYQgoMkyVTJZxS5V/dcmQCZFvqxCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047410;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VaA7PkH1fQe969AE7x+nQocSAEZo4YY6dP3eNNZbAfk=;
	b=yGuKFuLtuFJ2gRIYWF+uCUgQE5o5MwmtTfqk5GQ0+OE0ZQMutG0/SQMv2zUS5KoszZL7
	 M7TE+hoi6JseuUW70ij8USq7Uzj+BTm2xKY2YrkyxvUgMOUs8/vEWK1t3zyhkGrq4SxKo
	 YndfSyQh6MNQ5DbNHyepWufwzCmla8fIJLsyGGPnvZsvmaIrWJ7vJq7JrjjzWNb8T2uEG
	 weVrHdZaCNa58lxD3FI3i92ulD/hkuiz3s6GhpsVam4hNEJWjakDle7DGgKl+Ys/a3Lfm
	 WvuNz2j8YlZnddWqZDuIh+a0p/3dBxh//+xKDAFoFDGNx86Nmbk+k/els5fAkLcDgbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUYKDzm1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883E5606A329
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 14:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUYKDzm1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 089941F0089B;
	Mon, 30 Nov 2026 14:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047410;
	bh=VaA7PkH1fQe969AE7x+nQocSAEZo4YY6dP3eNNZbAfk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UUYKDzm16KmR/AYd709g4hhAf++7OmOJfXlY4nYJw2ga72Cim5Tf+mQejd1o3Vn84
	 //fMhucaH+urLrP5xklcgDzGwzbVCKZ70TBkSO11YDTAsVpanjtClQlsGrHJ/jMYO6
	 xGvj5Q+9oTHAVZ53nTo3fQiqyYvdKJDxGjgq8j+aCosn5f5ZFcCYa6lKy7a3lO3/Pn
	 90DKUo2NgBH4SFGXTyFYig11G7MYVp15zMnJ8q8eX5AFtSDmCkczQcd1fKYvMqDhgq
	 Rj52+1Vg/Fu8l3rXPMbP4+imB6PdR0unfIVjTXM6CRoqkvN7808Sj1Av+sH9KAAQh3
	 0QtohzXGCaQqg==
Message-ID: <sashiko-outbox-241348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] gpu: nova-core: gsp: fix the PCI location sent
 to GSP-RM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Courbot" <acourbot@nvidia.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261130-nova-gsp-dbd-v2-0-63473d4c2bce@nvidia.com>
References: <20261130-nova-gsp-dbd-v2-0-63473d4c2bce@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 14:03:29 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-nova-gsp-d=
bd-v2-0-63473d4c2bce@nvidia.com
