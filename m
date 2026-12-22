Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913364;
	b=EHipFiGkEpTgo+H4ujMyM/WkDqYLwmDQJiSzmCPfmyrJq2kLyYtXtm5KU48vu9Yzx6+N
	 un4RGuPlQv4huhPJnCdJiXTSROJUhU5+SoqgiiuIB7g4S6LInsCyVJO0PeP4syZePXqqc
	 lqii4DeNbWn2P7a4iOvj/K5T6MEX8fJsP5RMhgMjS1birsQ1mC3ISdpWcqrgxwzLzgJBS
	 YdxM9EdXHhfK2be9OyfVNZYypHhPEUYQdJDr6ORSZ5VOCLm8Wx55isZ8vH63+EwRaVO3y
	 +ZgWWE/9SgR6RZULY1QuCttSKYQM46HWC4s459MTCoXvqJHmHNo03EHcwroVYguHzFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913364;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Mn4ANb6XE7Jc6OSTfsj19Y2UD52Uja546chpHCEjGmE=;
	b=onQFDcTdYpZl3KWazdyTO7EWUKlESsYFPnq+WDpdE3j9YVeqhKKoDNajZhpabAD77Kzr
	 gbgAMsWgB+qXxSATgVM/OfnhByFNy0Hu/JH1yUyVyqJbrImCGy1MGaxN13ukD8Ubnx98P
	 9u6g+xbADxICttwrOP3lpq597Gr39WandN1wPHTf67r6FZ4LqvpI3qlCnkdFU+FvR5hwa
	 +rsxv48e4kYWeQz22mFgtkI0myho57vLmoIASgrGMyJtNgv74W1vMyvsJacRWqXmsZT0p
	 gW4xhRpUjVD696pZzrIEpuu4YpH4pdtjDvXGojMrOd8+y8VJxMOyL6GuSfuJ0EJk61Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzbNQMFy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E97F606A6A4;
	Tue, 22 Dec 2026 04:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzbNQMFy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9DB1F000E8;
	Tue, 22 Dec 2026 04:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913364;
	bh=Mn4ANb6XE7Jc6OSTfsj19Y2UD52Uja546chpHCEjGmE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=YzbNQMFyZFavquO1JQxazFV2ow+K4huTsCDgz11Cyn82jMRk3rpscWIzohUdCwAXu
	 x+69+b86qoiMEEbA5EOHrEvo2s1+itAa2eEmqBGQdRsfIM4UXbsJh11J7FWhOa0pve
	 y8FvrNb3uhnvrdaPcjyTZyC+z7vdh3zScrBBQy6HYuWq0y5llrniFy55PajHFg5afd
	 dYoW6xVLy1JqdFMvVd62Ur8QJaw2jirwBhqAWPcPxzZUju97paeU9tsDITl6f1qduR
	 BgeHtvldY01atw3osGFUEE6yySiRLIh+dNz8PfSwaofUIcTgFHex4txLBOL/FsdZO2
	 c6vWqcikcQYbQ==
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
Subject: Re: [PATCH v6 03/27] liveupdate: Export symbols needed by modules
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
In-Reply-To: <20261102153656.1431701-4-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-4-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334514.2593083.7814062695648240884.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=332; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=w3dJ5WlwJdTMb7tvYRw+7jRRGbsv8uWmi7bkp2rVgg8=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsIeA3ylwQa5Hkcg91YRXjo0eLVVz5QSCU1e
 nI9yIk884WJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7CAAKCRC7dyhM23N6
 3gWmEACIkPITJTGs+6m6rbBl7U/K5oVJ78hfLiIXb1YkZZEjgmv1cUDLBPW0c54V3dNuZVE/ogN
 EfjXnBA0EIEiYMecPMSleNsX8hv0gK5ACMiJswrM0EckkFei6p+VLWJO8HbPe7r1hdkPjI2KATY
 19Qtc+/RTQvlIKKzvrNTJS01KCNCQZiUOry69zk2ry54bJnQUPn2M8gM64fyQy+2T6yNhMgmPmB
 cscC/AOYIA938Htm2Ir8mHDbwm8E8c33bvhrbqSWaEVQo8KQzgwPDVMraTkl1PfCIA8Z8PNEWUk
 hVvXXsgebCzfzJslHyqVMRIvlRKEDrQeRKRZorpd4IofOf4VU55ETH1Ugxr8XZvUStIXxNXXtLc
 K3LXAvUT31NzAscNlTI2Wos//iNno3MwOEbhOLOrvKUJ0Ed32ues95kYgvBPkoMRmYmQR+KYO18
 cuHo1QopeBLKAOYtZ97DR/jsyhw7otZwO3tjeCYMV0gSU8zFRERn+5nAdpW63pzsKlEW8+Xgedv
 TDKk/Of6h+3qc44d9jcH0ucSghgNBogqIXfNkZVFryEFXfYZaLtevtkMrndZy5n7Od/hr+WLW1Y
 2NyzEMIIoUJyzLK4xLguzHCLYC+GpV0NGbN1tGuFJQIBkMfQyD8k00PY7BvL3eabqpyJ/L8PZ5y
 LqG7dh7yh7TeVrA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 02 Nov 2026 07:36:32 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> Export liveupdate_register_file_handler() and
> liveupdate_unregister_file_handler(). All of these will be used by
> vfio-pci in a subsequent commit, which can be built as a module.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

