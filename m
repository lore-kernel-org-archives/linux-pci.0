Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864440;
	b=Q61pGGUQfgfeXBUNQkKxwmtwik7psgbBKVTqXpCf8Il1b92MJVWSYZYKgOkLrzNanUNA
	 dIh03stTtgLCg+IdQEhgexS3MEQpkMKtIrxvQHZwgTsVHdrk5cJAu22chRVK45n+L9lhQ
	 +Qv1yfYpsfYTs4CM93KZlIAog9kuSNDmd/J5Fftj716nWCcRZ3ZspXDUSiK+4bgXQ3qwt
	 tMZtJrT65ZmMoUVGcwkPsgMkwY3efq/nORRiAz29yehO5HGMc8wDj6UGw3C2+5AQLGNc4
	 gIiycgPurQZ1YO+iVyhgDybK4loLWFxxOCVMpMJkFW/F1vIwPMSR3gihrjC0rUHfNoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864440;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Rr8pMY1QHmrpJMRgQTZsnMh2brbipiYXsLAPt0DwBrM=;
	b=Bn4wmDWqpd82CN3LLUYyrBPQu0Sj6q0rqENKDuS2yv6jfJKeQWFAv1mwalFj04Ayse0u
	 lUcKh8n9MhRB0u01ew8Gz15Vtbf5XLIF47glDw90983FB/keievrdk8BK9ar+V3hIsUkt
	 2YK3w1KxqQGAxbrV/29+Lh2hTrVOPkAzVc0CWsvdOy2fNzqUt451cMR1mM83oIENnnM77
	 LzzjEgx/pEryBq9UATQyRUxmVaPvGG0t0sqiaPSqibdZdlDq97JbGNMSsFZp9VloBtyrZ
	 tRsvRBpH7jAPPBqK1PBuUZ4F68GFbLoZuOde3aNpU7dxNGY4hpBui3icGMHhVoSy72A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0zkqHPl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC2C606A31A;
	Thu, 10 Dec 2026 01:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0zkqHPl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D76A71F0092B;
	Thu, 10 Dec 2026 01:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864439;
	bh=Rr8pMY1QHmrpJMRgQTZsnMh2brbipiYXsLAPt0DwBrM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=N0zkqHPl5lhjuBaxak5qcrTW8SMViD/C5eyYjAzD4KkYlm9/ObsH1fvOiTOGeXn/9
	 ZWiXt48IVeusQc5wfGir0ejiUPf6hgqI3e+/GgCmKCgkOfoI4jp5ctMUiF+UHmvZU6
	 /JyWZ+Tb668WUdLDv0qFD+FAFGuz/Xiiq80XhU1sh1Lag8HWdZoDZvW5e2nRzt0eEN
	 LXsXvvsA9UcLjbN7Z3hpihSRiQVNLMLgUW2lQsVDGG8SAoKZ+Bmi2rUk2VaE0jOzNk
	 dpCym+7JaFOBurBU7VoBGO1NdY/Yr51LczTLIjwb7VkycQzrrDmWikQ7kwgp1My3hL
	 j8pEc7Zdo4lMA==
Date: Thu, 10 Dec 2026 01:00:26 +0000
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
 sourabhjain@linux.ibm.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/22] ACPI: APEI: GHES: allow the error status pool
 to be extended
Message-ID: <20261210010026.7946f512@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-9-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-9-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:14 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> ghes_estatus_pool_init() always creates a new pool, overwriting the global
> pointer. This is sufficient while GHES is its only caller, but additional
> firmware-first providers need to contribute capacity to the same pool.
> Concurrent initialization could also replace a pool that is already in use.
> 
> Serialize initialization, create the pool only for the first caller, and
> add a separately allocated region for every caller. Destroy the pool after
> an allocation failure only when it has no existing regions.
> 
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260518123939.A9E15C2BCB7%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
