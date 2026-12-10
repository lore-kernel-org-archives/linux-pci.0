Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864545;
	b=iO8JehkOSrN6drH1TXs7iTmz2/H/Q5gSqUhkv0Gh6o5iDkmOp+Ssayj0OQicRIm6t9Iz
	 6rbKcIVCdlhHqAdxNQpERR2xgGPr5xT15/jh320pT7XADpyVU9SaOu5he4dpWNYpo0Xw8
	 qLAxU4nm6QJwHi6+POzd3TaQPX5auloqZOAcz+ACHX9VG/zWk/FR+1bzX9cbzU8U33DAO
	 0PKI/3fMeqXLC2HO1wIo7BGjEjUtX4f5fSi2VNd6z9m41kzunwq3uRiUl/t7hYoCwn+Lf
	 QlXsONjjcVkGdVzRBsVMib0LoNvf7A+q1tmQdXU4ezlBlDgOluDurAlif4H8JUVvp2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864545;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qoEWIm/CTkV28tacijiCxT39TwELLdrbo/ztiRdaP/E=;
	b=Rb6wA1LMciKG11DpT6wx+rVnci487/RidIQRiPSEj/kBbnH21hkDgzSmzSdDhpjZtfGt
	 4Q7xMt8ibWVsHKCx35HvMo83tB+mlsyIoC6hWqNYSiF/BMzf/ubjrkV7Q3Ig+f+910oM+
	 tlEfK/XCijGip28KpM+eFgLhbw5mObowopyM300RpSUQaRBoKk9xMSIfb+hy/6uMjJ+uG
	 Gak0WHX+2cUCZgQXXuPlURNJn52abyEIkWkYslhMXuMwGw3mHLVBN4LV8RTHQc8Ny3SdN
	 IdbzWEOCeFn9N1fPScc/2NXaVj8QvSjEibo8ygxQnzVFnU9i6sayByrPGCnHSivX0eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFbf53Bm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D01606A31D;
	Thu, 10 Dec 2026 01:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFbf53Bm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56521F0092B;
	Thu, 10 Dec 2026 01:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864545;
	bh=qoEWIm/CTkV28tacijiCxT39TwELLdrbo/ztiRdaP/E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dFbf53Bm37CvS4EIY21ElMXiVXaVtVZraVdHMSYp0prgCt3COG2119TOkgCPX4UXu
	 7iq1rfbtzuOrgr2OUhrcBm4eRo5XUWyNS7g3EubaPD92fDpvS9hiHN3ZHO/fCEmxL3
	 MMDpoM0V0wAkWI2Hi7Nnf1iNzf4fz3I4opCvGT/CQsYNxSyhrZ8mbApkDf4/3knbTq
	 eox0C2LxXjZfuU3OVKd+aHZpRQZ0BLzGPeqYNu0Xa+2l+ztS5gyZdvgg8L4TP9EOrc
	 A/RuCcAwNPBsDA1FSFS3xdSkAqG03rSFDJDwXw5PTn8Kij7yHXgg3qhGMlFD9xKsxT
	 jM5d22Uh/XD5Q==
Date: Thu, 10 Dec 2026 01:02:11 +0000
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
Subject: Re: [PATCH v8 10/22] ACPI: APEI: GHES: keep task work valid through
 error reporting
Message-ID: <20261210010211.192a8272@jic23-hlaptop>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-10-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
	<20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-10-157aac88560b@arm.com>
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

On Thu, 03 Dec 2026 13:40:15 +0000
Ahmed Tiba <ahmed.tiba@arm.com> wrote:

> memory_failure_cb() returns its task-work allocation to
> ghes_estatus_pool before handling the result from memory_failure(). When
> memory_failure() returns an unhandled error, the diagnostic path reads
> twcb->pfn after the allocation has been returned to the pool and may have
> been reused.
> 
> Keep the task-work allocation valid until result handling and diagnostic
> reporting have completed. Return it to the pool through a common cleanup
> path after its final use.
> 
> Fixes: c1f1fda14137 ("ACPI: APEI: handle synchronous exceptions in task work")
> Reported-by: sashiko-bot@kernel.org
> Link: https://sashiko.dev/#/message/20260708144441.6E1181F000E9%40smtp.kernel.org
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
Fixes at start of series.

Otherwise LGTM
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
