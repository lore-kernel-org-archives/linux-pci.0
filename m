Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913357;
	b=Fr3txym6NEfydH9Gnds72zfMunoT1p9p/DYcyCTv6N2asCiEFUD9S1TBSdEZzKs+PuVS
	 TgUe3Q/ZPxFMAZJwlb17gkoD0i7GbreZrasSft393lo9cVlSBCN8DIstnXDv4aTPdVtF4
	 YtaFez44DQlXDJT0UydF+TL/cfglZaozZdbZr8QhwE1SCxXtbfAoZ+Shf+4LtI/7XKc5f
	 mUXw/rRnr3dqBOkgKMFsbMetVHgJiQAS88khjtUCJrgXeof4XwtEb+RSFfzb9W+eIjpPn
	 Qi9QofxmEW2ydumMPsCCJ015TTmBrQwAq7E+YA9shExdFZ5jMhk8wUL1LgfAQzumUBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913357;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YfK3UrA2aBkaN5Jw8SGzvwMnTABnbCx47QAPi4hTtnY=;
	b=Z763uPUWRnOTEw6FiV6tD5/37mHWSdkgFDss+jBRAdzbjZYRQxuPIij5AWzcIvTUMsXX
	 pwwWIBdlCsGqd3HDPfkvnbftLY6w4SbJ6QCuWpsucTWzL9yFsWlayjZw4OyIUCNSLOgzP
	 ZISqYxK1qt0WrH41z98Xk1clvZycyCBX5cIweF7po1mjXLmMEqbqkUp8/rIQuKC9EYWli
	 4c6tRWhVu2IHttdqo7Rj51z3GaYfvL5JH4SkiWvgtg/hJ1z7Fo4Y1almxkh5dud4bs++1
	 kAO6LNYby2cG+9rth6VilkgPr0PYo1P56yCIHYFW0JiFz9QFchDg3WR93Gm12tvoHJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ey0M8N9m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9726606A693;
	Tue, 22 Dec 2026 04:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ey0M8N9m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292731F000D9;
	Tue, 22 Dec 2026 04:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913357;
	bh=YfK3UrA2aBkaN5Jw8SGzvwMnTABnbCx47QAPi4hTtnY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ey0M8N9mXHT9PeQf0L/9WlFXKCeRJcYSq2fiQ/5SjMosSerrN79MWY5Xlz820Kfhy
	 wqUMGjgYOw6c9DPTL4Y/em5XRS1RpB7skkkt2/6tKQu6Iq1QJPKH0bRYUseKcCaiG/
	 9AveZKfNsrW/a3kY7cbtv73qtMa7Hi+MBwQBOfQNlcudMMKzdXpQLw7fROH8+WekOt
	 V53BAfDWlPd6BAB9UqewOxzVtHX2ckgmGtmDW8zu5yJeQ+Mtqn874UnTivy4KPdTIb
	 0BShNcRWMlhOnYZzPpMr1Q7IXNAmfeXa7LWFdHLf7vB4yQySD3fY+YnjWPOuIb0xcg
	 CrhJ/2HOVlqlg==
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
Subject: Re: [PATCH v6 01/27] vfio/pci: Factor out the reset logic in VFIO
 PCI device close path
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
In-Reply-To: <20261102153656.1431701-2-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-2-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334512.2593083.13231086951888859336.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=532; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=fAOwDWCW2BEiOb1H8IUt8DZD++XecT44E2mI+o7Tf1U=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsHkji5HCD045kQzYCn1ZOClGof7kBdAKsrh
 VzLmtwEeOCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7BwAKCRC7dyhM23N6
 3h7YD/9ObV3dZTvz3ukJiebA7Nd3Kyab95jLO+0EzfI5vIwcdmaR/evp+KtNHi/Ykyvs+YXm80I
 9VP+HJd1eX2aTfrTwVRkU+Le+fmGxDYYS1ruped4A6ylcHe4qgN7Uv/ic6eaLJbXFz6fcMZtXAP
 d2YjUN8KFZnBUSkU80kbxwldzniF5LzTR5VS093CneKkMe36pfP70GGPdL8WTXS38dBkSMBABSo
 S8HKbGDw/YZciBE2zzsE5ZcU1MZnzP5Ir/Vs3Kg3OFeH/S2Yqo7EMgq1coN7q7oi3hotRvmuPL5
 l1FBAWVJl0YrIxPI+JP5Da02bHQI/NqPLEQgNk8iKtHSV34IDMQFx3xpHZjunS84CgkkChELc3g
 9mYFw6A+HEx/pMU9q5yJnl8Y4duy1uSYow+Kdqdsb6LDjvDcUBMcShPy3uvH4jNtLRSHmAdPHzC
 3E8byyRCYUJ5cm0SkHMGyz2geozTPmrcXaWjD3reIIVWqjlw1Q3vG3KVXvatG8h7VtRWUzmpBzZ
 af8S8l4zYLxqI9QAnKil/DgEEr+8PymL94aZqHXzv1YGloXXuCnZ7Llw99TkFnFOr4NzWqKajEE
 s48lj4y1hgRP7jC/5mRXpDdQXWzFunpYPdDT05GS1gyp81i/8QDRRbLSOwfj+AmkCeVTtzsdsb/
 1wnUFjH6PI6voaQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 02 Nov 2026 07:36:30 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> vfio_pci_core_disable() is a very long function doing multiple things
> like exiting runtime power management, setting device to D0 power,
> clearing bus master, clearing irqs, freeing eventfds, releasing device
> regions, unmapping PCI bars, and performing device/bus resets.
> 
> The upcoming VFIO Liveupdate feature will also need to utilize same
> reset logic.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

