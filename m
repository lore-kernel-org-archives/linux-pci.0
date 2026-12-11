Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029759;
	b=XWSIX6dm9dI2gGdcvfM1bPuA+C6/p+hCYS2hulwnDWkY9Dh82LqSRGbwH5q+2/v8ue5X
	 gsoMWJo2zkx3ciV+CLWAHcif4pvEaKB9+VzRHDb4PHf6lXnZS6aef20HWP10uRx4x1+4X
	 pkCh/MVK7qGfvwid7d6EKtMkiNF58bck4rwVwLkCtHzu/lsUCOVLJhN9ouzWhF1V1M4J5
	 9pHYn0nrfKi1tFErBRdIDuw2IRvsCLqtx3fZUI5Wud8luPv08qVY1otZzwxcTqcPxjqi3
	 UJhdmqNixAHaYuCXT26UXbLbwRjVwnV3+oPRUkg8RcM581r5Zipnu/2vrWO1YuTicZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029759;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=b0KJqKBV446z0zzfFgHkzY5VXCZgdntWU/awX2TmaAw=;
	b=5mUz+R/KjDW1xeBzN5o2l8vQ2v2niVJNZq+Xt0xHwlmjInLHrKmxPSlZahSOIFrrlB0+
	 CGLv2/wbIB3MoS74YnQSyDoQdE/VFuMzK8G3Ll+mUfJoLNAo72sIfSzcyZhWB2s3FqQJk
	 yxShMQ4OVyRhn3VoEDaYkzKL4mXmmsZcv34taeMG937SOOW/IX2e8+hh8Z+CUpFCZj8RB
	 pzkemHbmiCT+FSsPCEvoAkcy1eSE/d4LuJkMALbNw1ijbKiuAIbc4ZEwKUpffvBpg6HpY
	 HmB3W7rmm+/J+S1yBLvK0Bif/pfuyZZFvWXyekbSTD54IXqfbw9fBOQCK2reujetZVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzunxUqC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011A9606A31A;
	Fri, 11 Dec 2026 22:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzunxUqC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46B4F1F01562;
	Fri, 11 Dec 2026 22:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029758;
	bh=b0KJqKBV446z0zzfFgHkzY5VXCZgdntWU/awX2TmaAw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EzunxUqCU3kvl/lkIjCeJb915p9O9pg+jMwy+Uk8ZP6G5jd8fwkPSgEbRF8RMx4Kw
	 nwkGOwXM5do7fyC7t4Ui7gepCYLD+ch91omCo3BzFFfLzKSFcnWiBS6E8zzLMhjWmk
	 QbF1KDxLCTE5qIqdNujAMgkDW1zGOz3F0fQU/uCC30Y98nXOHAvoa8Ec+L59Ek44cs
	 QbO47C6MwR8UpMCc2LFkLzV9yziJM58/eWJZdOK72z99y9PAwW4oJtSWGDfmOOf8Wv
	 PjmgUBJI5Al3dH9Ux5veaF3RtXBVZLCX/2HznaJw4iZtVWBZSoz+vaVkGgC31k6UGH
	 EbEqZ0AJ3hIQA==
Date: Fri, 11 Dec 2026 22:55:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ahmed Tiba <ahmed.tiba@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck
 <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, Hanjun Guo
 <guohanjun@huawei.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai
 Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, Saket Dumbre
 <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, Dave Jiang
 <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Mahesh J
 Salgaonkar <mahesh@linux.ibm.com>, Oliver O'Halloran <oohall@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, linux-kernel@vger.kernel.org,
 linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev,
 linux-cxl@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-edac@vger.kernel.org, linux-doc@vger.kernel.org,
 pawel.chmielewski@intel.com, rdunlap@infradead.org, justin.he@arm.com,
 David.Hu2@arm.com, Michael.Zhao2@arm.com, icheng@nvidia.com,
 Dmitry.Lamerov@arm.com, maciej.wieczor-retman@intel.com,
 sourabhjain@linux.ibm.com
Subject: Re: [PATCH v8 17/22] ACPI: APEI: GHES: move vendor record helpers
Message-ID: <20261211225544.7dafef1d@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-17-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-17-157aac88560b@arm.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 03 Dec 2026 13:40:22 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> Shift the vendor record workqueue helpers into ghes_cper.c so both GHES
> and future DT-based providers can use the same implementation. The change
> is mechanical and keeps the notifier behavior identical.
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> 
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
