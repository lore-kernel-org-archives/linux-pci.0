Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660902;
	b=3bA++YX6/o9QbRpf4fXs8i8yOGTeB7CaXZKMqQPK22Y+Y5QWXeM7irun6bb+/3n/0/t9
	 Uc1b6KUixnvAiRqUpssN3nERWcIW/yIGerq2mghSiJQv1XVrk6iRgnqLqh4mhlYhbQKv7
	 Ny+AVWcz5GeiY80EAIr34XclIbncWPODQMXNJD7Fr8ah1DDsb6xsLDnUvT0c45hRPQSp2
	 tlRV9UPkValgYoN+dYfUgGX8c7nT7FnzNp3dfIZBmuah23dHZ9VzBAC1P564IIHtc2KRe
	 y+R3Kw3wxt7rZDXsehVgLt1F80RkdnQpIuAx6ffrd5PjpaqOSDpLVWuE96ba2bfm8BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Yk2fqnrFrbA/c8XlI+BzzwWnRvoW0ZS4n6NiC8tohC0=;
	b=cfDNHIMXp+Idf4Y2eCSw+Nnd73k8qdm3XAIkewZoCtj6K3JK9R8ytIenTmYmgUV5eiRE
	 vkiihToUB+uW1f3Udy1g4+YAH+UGlfQ8/6YJkvR0LIyHcxhLoNSHWf3eYrTHHCYZQNLhT
	 x8sb4kssXQuvljb+RIqp3lGi/GFi3kMcscd8Y0igwj7lEPh4xbWIlk+f9MFD4Hj+Nv9DS
	 Y8dr8UX1JlQ7f+FwRnSreN4a/W40vYdxdqJ96KVvf7AgRjoykwUt0oirgU8Mr6a9xWgUs
	 IV3kzPbZYVw1SckNqHIkdDSsIpz8s9maayyHrVbklpgO1xeeLX2ON+8DN6l+2YccNmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwGmWP2N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD52606A322
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 16:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwGmWP2N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84D5B1F00A07;
	Mon,  7 Dec 2026 16:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660902;
	bh=Yk2fqnrFrbA/c8XlI+BzzwWnRvoW0ZS4n6NiC8tohC0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JwGmWP2NyKpswavmsMnDof5aLF6AjTn/6pOrYWYmfW53H/QklDTj5WnSyq80A1XOI
	 wM8ErTAe5zmpbcit8W4x+GIINWNp4Ia9yiBBKMiIz7DMC/w9Hx9xosftWQDwFpKjev
	 9zU2RGp4PmKchRsbrnfZJFm1xg3nZEBchK23h1/7TrBjfKplTO9o0OFzTz+MZx9wWz
	 mW85oIBj0yFW03Qm5kE6UpdVYSWYanB4W8CJQKlaCJ03zEVffANJCQSUVOWG7wwaUY
	 z+sev+RP1kI4M7w2nhf3VBXVUK8JpAL6K8xN16KpSs0+KebWUesvhP6LIpBg+el2Zv
	 Qg4dOWU0kC4Yw==
Message-ID: <sashiko-outbox-254472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 00/14] vfio/pci: Add PCIe TPH support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chengwen Feng" <fengchengwen@huawei.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261207114818.44003-1-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:28:22 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 14-patch series:

- Patches 1, 3, 8, and 9: no issues found.
- Patch 2 ("PCI/TPH: Fix tph_enabled concurrent update race by b..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 4 ("PCI/TPH: Refactor pcie_enable_tph and add requester..."): 1
  potential issue (1 Low)
- Patch 5 ("PCI/TPH: Refactor pcie_tph_get_cpu_st & add requeste..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 6 ("PCI/TPH: Add helpers to check standard and extended..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 7 ("PCI/TPH: Add pcie_tph_set_st_entries() batch ST entr..."): 4
  potential issues (2 Medium, 2 Low)
- Patch 10 ("vfio/pci: Reset PCIe TPH state on device open and close"):
  1 potential issue (1 Medium)
- Patch 11 ("vfio/pci: Add basic NO-ST TPH VFIO device feature su..."):
  7 potential issues (1 High, 5 Medium, 1 Low)
- Patch 12 ("vfio/pci: Add IV-ST TPH policy and TPH_PROGRAM batch..."):
  19 potential issues (1 High, 14 Medium, 4 Low)
- Patch 13 ("vfio/pci: Add DS-ST TPH policy and TPH_RESOLVE capab..."):
  5 potential issues (1 High, 3 Medium, 1 Low)
- Patch 14 ("vfio/pci: Expose per-device TPH state via debugfs"): 3
  potential issues (3 Low)

Detailed reviews have been sent as separate replies to patches 2, 4-7,
and 10-14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114818.4400=
3-1-fengchengwen@huawei.com
