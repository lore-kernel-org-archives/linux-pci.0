Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379185;
	b=y5Z4ds4M5NCyajWmJi+E/3F5z1u9ZUqI5t5zW+ZTKj1DuhfqGEb35laYntVP1K+Bn7gU
	 MbjaFYL6UBdehZE31E1VkskeyS7G+I9OXwkcWMn5VMldnPSas2bfjvk8TgRpXQcVi0SSA
	 kxs6jbu9ZdXpxbdB0YOaYtsEfRgne5vRCZwf50iTmjc+2TWXsF6JXmAMLs/O2d+0FxFbM
	 aCnGZ1vVQ3l9dGUcls4QaSKseFpW72SGbPaxnpE/JZNNJgum3hv3v7UY6YpYK1ss8Fi5r
	 THPJDanGVOShKvv0KTMf9fsnsWRw2Bfkjl2fjsZ6EZjiEp+r28tuIKU0+X2oi6poC6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379185;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GZjXk5zjwQ4LgqI1jdD8bFfMnIpwYW3OH5xTXEqsWEo=;
	b=FTjXtpUp3XcPIsw7ets9EPP5dr3KpmJX4gH62zOkbronNgZC2hCIsRUNdZ3RvxjDuig0
	 RA4S/1V/7eesRNDgQZvcm3hIpwIWMbhtGGuq3yUY8dODow1Z36AMiyFkdwEgVjCHtYNsA
	 oQAyQ/XYH/hVpVoHYC20EWHXqU4A1zvVtsZ7XPIngorkXkjciu2Xj9UawsVIAt2VU0QjR
	 Oih7oX9Dt96NnQ0gRZJZ7POlrSdTCIZq9004mUzAOjzXn0X1FCiBjDfuciHVj7kIeLt0x
	 Wq5IyDaPyQz6OuZrMPJHtjZafeWkva8jC8GMhcsbzB4RHZSgTWaaE5BQjKjxNBcQJFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6Q1miBX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E92F606A337;
	Tue, 15 Dec 2026 23:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6Q1miBX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F99A1F0156A;
	Tue, 15 Dec 2026 23:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379185;
	bh=GZjXk5zjwQ4LgqI1jdD8bFfMnIpwYW3OH5xTXEqsWEo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=B6Q1miBXVKXZ9lKV/BZ42H4hqPBQi7vBrR3kDEZR0J7o44ZUXWh0zE1d3erYzrkGy
	 2vbN+cxiYxj6JsajI4MOuJ7cHqtfcpGGwyCrlGXJzF/LXhuBUUeYQDcKZcWe2XsQFs
	 +trPbgg5b4UUSc+kZEkBAOYBKDOgROu1MgHQH9rFcs41XMQlSvXi2l0bQVEGlWI55A
	 ZY+srVILWYmfE9vXEZ97aLhfn1HXNeQbWmMWwZ1Ea0hslPK6n8QJvwYF1jyN0RtiHU
	 Kh1jlMz65P4gtYdGMaLz59YuvmFWpadk2tpujvVy4Geg625qEZua5UE7dbeYWHq+OO
	 ot6OVcX069RlA==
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
Subject: Re: [PATCH v2 05/18] selftests/liveupdate: Build vmtest.sh's
 binaries with the Makefile
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
 liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Jordan Richards <jordanrichards@google.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <tatashin@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>
In-Reply-To: <20261214182938.3188494-6-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-6-dmatlack@google.com>
Date: Tue, 15 Dec 2026 18:59:32 -0500
Message-Id: <179737917281.3358903.8788876371144027571.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=830; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=UbuXMle5/W/4hlPaiGSb0nt8CV1F4EqO7YEkH3BwGYg=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrIdRq85sJTF/7KhtULhyQkxh4oARKR+AYqGNOv
 sN5Bm/zOzCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayHUagAKCRC7dyhM23N6
 3ii+D/9wdk7K8WddecnYJNyNQYcBWOannS9tykNKLRUVrjcfo8zEG/elvAhM9Gi7OMZ/APdKgm+
 IKiCmP0wgZfFG5UDRk7amT9kx0NkOtdt37s7BdDCcJLjlj/1PtPPADY3anqdND7VR0KFvudbiSs
 M1JtwrFOuVaswqwtFfA86ocx2WMJffL898+8kJqcyraDPR4rhcNyXbExu3IyhVJhwaDK29GOQ26
 Um87eMu387EeV6Jhk88C2ShtDaSCYLlMe5hX584HulQ0Z2HqrShquxvtnvn+sTUsymqaSvk1kC4
 yg378lV0dYfEJrF0CgSQfbJqTbcPxJCJZTN28LCT5fsVcqg8MYjlKCjjIuScSIJbI3t2g4i3TTd
 UjcQsAWeqg+sfN994Wl4X/8/jeiT++T0moA04EJzMnWgqaWi+SNL4VIQ5BUeiHg52RE/ZEoAL2T
 yor21n08Y95AgaSZSiFU8KQOQ2xpcAjxEPhOFB3zfGb+plQx90EWBQtX7A4Z/6stFWRPfPfTyDI
 YDAl5jr1DEHRi198Jm+Hj8JxZ2vVjf1L56kT9L9lmm6bymvtRB/5hD2n5O6ghOrS/BQAzxU7/s9
 UcalyOl24epHXExPtK0anx14oFPloHYd4q9ApLjVxxOQche8TX4Pve0arVXgZi+MHznXBJgzL+Q
 i8hP6IManXZFCYw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 14 Dec 2026 18:29:24 +0000, David Matlack <dmatlack@google.com> wrote:
> Build the test binary and the init process for vmtest.sh's initrds with
> the liveupdate selftests Makefile in NOLIBC=1 mode, rather than with
> separate compiler invocations in vmtest.sh. The build output goes into
> the workspace, and is removed first, since a workspace given with -w may
> be reused for another architecture.
> 
> This leaves a single description of how the tests are built, so that
> any kexec test added to the Makefile can also be run with vmtest.sh,
> including tests built from multiple source files. init is now built
> with the Makefile's CFLAGS rather than stripped and optimized for size,
> which doesn't matter for the initrd.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

