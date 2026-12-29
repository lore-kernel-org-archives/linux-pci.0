Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532652;
	b=axBUdEQdRkOUeQJhUiBFaIXNx7fFPzooLul7Jl4zcixn0xizCXJsMT9fK75btGqk2X/V
	 OQ//5diCExxPcpw0PXBB4awBQ7atDjcjShkvSLGuV67jqxkp5xjksIpqPFdJ6NNDfpJmv
	 MErjBs8zWg7IiA5rsJI1aQ1U60oZKmpIiZLfKypl67zR53YTk2QLgwR8/zVHDDjN666ka
	 vB+88Lp3Hpyo6TxBB6Zy8EJMjZQPdGYFS04Q6nYgUbEh8uxC2LumP2IID5HsTCry1OsIi
	 kI7r0svhPtxztk7O9Wm4cYVU7LoWhdsj1jXy2WgU4mLXcq7dIffkqygDe5+G23UIVkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532652;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=i5R53opGNcXRECWBxfWSrKm3EvSvXLNgAnosp2n2oGU=;
	b=u0sApEthfVa243s4fvbRru6CaIQWxESGENn6mx1Q9UrjMVgofD+Owaqq/pfVqHTty0X4
	 c6xBX3s5zn339zSymXp57DOsIfz9eGNiIFvOEWz5WOHhl6i33hR0HI67Cp8iwgkgl+P6Q
	 HqsRO5YrMxX5fRHbgvXA2ZiNEgmpoYy4xKcX9ryl3GHdNc5NNGw1MBQ6MCh8vaVEaBINc
	 z3lpt0CMayQ2TZmry8/Ri0sOZMX2q9O6znFFxHsbsqcWZKRVDwgdBf2jzOxGtJEz1GZiX
	 Hvwfs3GKmEyHSUJIKLgC6owJVLaUuDKB+sFidw8fyHBlx0uztA9E4j7GbvFln32Rlzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1AjAkDr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C792606A31F;
	Tue, 29 Dec 2026 08:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1AjAkDr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45C31F000D9;
	Tue, 29 Dec 2026 08:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532652;
	bh=i5R53opGNcXRECWBxfWSrKm3EvSvXLNgAnosp2n2oGU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J1AjAkDrp7+GpEXwXLQG0m2oUyofjrivu/Hvned0Awf0hNuJsCdaZhlhW5NmFFykA
	 Mzed6gVhJzEQU/fTAyHoKubL4QzlVmm//f3YHI7lqnDU4Cg8tfzt+3q6f4oirR4CyF
	 dxGny1SoIHckjKPB4iNOqwAp70SRP1EKPKSvqcjZqS73HXo656D1itQxy1USr7q/fL
	 tB5Ou0LT2qtqvIgrT5QQJnUTQL/3MKNDaAEaW+KYp1gAJLnUjT1NA1FF0Rcue35Fp6
	 4yMtpDDLedjcCyGOip/pValxQxaRjIxDUKv3p1FQ9a2n1c01mFFktuDMaJT78uetFx
	 LQ9f4PE/zsA3Q==
Date: Tue, 29 Dec 2026 10:24:08 +0200
From: Mika Westerberg <westeri@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux PCI <linux-pci@vger.kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Linux ACPI <linux-acpi@vger.kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH v3 2/2] PCI: acpiphp: Avoid acpi_scan_lock deadlock in
 acpiphp_disable_slot()
Message-ID: <20261229082408.GD2848@qnap.lan>
References: <2437768.ElGaqSPkdT@rafael.j.wysocki>
 <14165301.uLZWGnKmhe@rafael.j.wysocki>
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
In-Reply-To: <14165301.uLZWGnKmhe@rafael.j.wysocki>

On Mon, Dec 28, 2026 at 04:14:27PM +0100, Rafael J. Wysocki wrote:
> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> 
> Acquiring acpi_scan_lock unconditionally in acpiphp_disable_slot() may
> cause a deadlock with acpiphp_unregister_hotplug_slot() to occur because
> the kernfs lock of the "power" slot attribute in sysfs is held when
> acpiphp_disable_slot() runs.  The same kernfs lock is acquired by
> acpiphp_unregister_hotplug_slot() under acpi_scan_lock.
> 
> Make acpiphp_disable_slot() use acpi_scan_lock_acquire_sysfs() instead of
> acpi_scan_lock_acquire() to address that.
> 
> Fixes: 21369c77477a ("ACPI / hotplug / PCI: Execute _EJ0 under the ACPI scan lock")
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

Reviewed-by: Mika Westerberg <westeri@kernel.org>
